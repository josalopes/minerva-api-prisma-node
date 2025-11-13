import { hash } from "bcryptjs";
import type { FastifyInstance } from "fastify";
import type { ZodTypeProvider } from "fastify-type-provider-zod";
import { z } from 'zod'

import { prisma } from "@/lib/prisma";
import { BadRequestError } from "../-errors/bad-request-error";
import { createUser } from '@prisma/client/sql'

export async function createAccount(app: FastifyInstance) {
    app.withTypeProvider<ZodTypeProvider>().post(
        '/users', 
        {
            schema: {
                tags: ['Auth'],
                summary: 'Cria uma nova conta de usuário',
                body: z.object({
                    name: z.string(),
                    email: z.string(),
                    password: z.string().min(6)
                }),
                response: {
                    400: z.object({
                        message: z.string(),
                    }),
                    201: z.object({

                    })
                }
            },            
        }, 
        async (request, reply) => {
            const geradorLoginUsuario = await prisma.seedUserLogin.findFirst({
                where: {
                    id: 1,
                }
            })

            const { name, email, password } = request.body

            // const userWithSameEmail = await prisma.user.findUnique({
            //     where: {
            //         login                },
            // })

            // if (userWithSameEmail) {
            //     throw new BadRequestError('Este login já está em uso')
            // }

            const passwordHash = await hash(password, 6)

            const usuario = await prisma.$queryRawTyped(createUser(
                name,
                email,
                passwordHash,
                geradorLoginUsuario?.nextValLogin ?? 10000

            ))

            // await prisma.user.create({
            //     data: {
            //         name,
            //         login,
            //         passwordHash,
            //     },
            // })

            return reply.status(201).send()
        },
    )
}