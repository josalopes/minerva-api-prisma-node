import type { FastifyInstance } from "fastify";
import type { ZodTypeProvider } from "fastify-type-provider-zod";
import { z } from 'zod'

import { prisma } from "@/lib/prisma";
import { auth } from "@/http/middlewares/auth";
import { BadRequestError } from "../-errors/bad-request-error";

export async function getOrganization(app: FastifyInstance) {
    app
      .withTypeProvider<ZodTypeProvider>()
      .register(auth)
      .get(
            '/organization/:slug', 
            {
                schema: {
                    tags: ['Organizations'],
                    summary: 'Obtém os detalhes de uma organização',
                    security: [{ bearerAuth: [] }],
                    params: z.object({
                        slug: z.string(),
                    }),
                    response: {
                        400: z.object({
                            message: z.string(),
                            }),
                        200: z.object({
                            organizacao: z.object({
                                id: z.int(),
                                nome: z.string(),
                                slug: z.string(),
                                avatarUrl: z.url().nullable(),
                                createdAt: z.date(),
                                updatedAt: z.date().nullable(),
                                ownerId: z.int()
                            }),
                        })
                    },                
                },
            }, 
            async (request, reply) => {
                const { slug } = request.params
                const organization = await prisma.organization.findUnique({
                  where: { slug },
                })

                if (!organization) {
                    throw new BadRequestError('Organização não encontrada')
                }

                const organizacao = {
                    id: organization.id,
                    nome: organization?.nome,
                    slug: organization.slug,
                    avatarUrl: organization.avatarUrl,
                    createdAt: organization.createdAt,
                    updatedAt: organization.updatedAt,
                    ownerId: organization.ownerId
                }

                // const organizacao = {
                //     id: org.id,
                //         name: org?.name,
                //         slug: org.slug,
                //         domain: org.domain,
                //         shouldAttachUsersByDomain: org.shouldAttachUsersByDomain,
                //         avatarUrl: org.avatarUrl,
                //         createdAt: org.createdAt,
                //         updatedAt: org.updatedAt,
                //         ownerId: org.ownerId
                // }

                return reply.status(200).send(
                    {organizacao}
                    // {
                    //     id: org.id,
                    //     nome: org?.name,
                    //     slug: org.slug,
                    //     avatarUrl: org.avatarUrl,
                    //     createdAt: org.createdAt,
                    //     updatedAt: org.updatedAt,
                    //     ownerId: org.ownerId
                    // }
                )
            }
        )
    }