import type { FastifyInstance } from "fastify";
import type { ZodTypeProvider } from "fastify-type-provider-zod";
import { z } from 'zod'

import { prisma } from "@/lib/prisma";
import { auth } from "@/http/middlewares/auth";
import { createSlug } from "@/utils/create-slug";
import { BadRequestError } from "../-errors/bad-request-error";
import { createMinOrganization, createUser } from '@prisma/client/sql'

export async function createOrganization(app: FastifyInstance) {
    app
      .withTypeProvider<ZodTypeProvider>()
      .register(auth)
      .post('/organization', {
        schema: {
            tags: ['Organizations'],
            summary: 'Cria uma nova organização',
            securiry: [{ bearerAuth: [] }],
            body: z.object({
                nome: z.string(),
                cpfCnpj: z.string(),
                // inscEstadual: z.string().nullable(),
                // site: z.string().nullable(),
                // nomeContato: z.string().nullable(),
                // dominio: z.string(),
                // avatarUrl: z.string().nullish(),
            }),
            response: {
                400: z.object({
                        message: z.string(),
                    }),
                201: z.object({
                        organizationId: z.int()
                    })
            }
        },
      }, 
      async (request, reply) => {
        const geradorCodigoEmpresa = await prisma.seedOrganization.findFirst({
            where: {
                id: 1,
            }
        })

        const userId = await request.getCurrentUserid()
        const { nome, cpfCnpj } = request.body

        const user = await prisma.user.findFirst({
            where: {
                id: userId
            }
        })

        if (!user) {
            throw new BadRequestError('Usuário não encontrado')
        }

        // if (dominio) {
        //     const organizationByDomain = await prisma.organization.findFirst({
        //         where: {
        //             dominio
        //         },
        //     })

        //     if (organizationByDomain) {
        //         throw new BadRequestError('Já existe uma organização com este domínio')
        //     }
        // }
        if (cpfCnpj) {
            const organizationByCnpj = await prisma.organization.findUnique({
                where: {
                    cpfCnpj
                },
            })

            if (organizationByCnpj) {
                throw new BadRequestError('Já existe uma organização com este CPF/CNPJ')
            }
        }

        const org = await prisma.$queryRawTyped(createMinOrganization(
            cpfCnpj, 
            nome, 
            userId,
            geradorCodigoEmpresa?.nextValOrg ?? 100000
        ))

        const createdOrg = await prisma.organization.findFirst({
            where: {
                cpfCnpj
            }
        })

        if (createdOrg) {
            // const pessoaFisica = await prisma.physicalPerson.create({
            //     data: {
            //         name: user.name,
            //         organizationId: createdOrg.id
            //     },
            // }) 

            const member = await prisma.member.create({
                data: {
                    name: user.name,
                    email: user.email,
                    userId,
                    organizationId: createdOrg.id,
                    role: 'ADMIN',
                },
            })

            return reply.status(201).send({
                organizationId: createdOrg.id,
            })
        }
    })
}