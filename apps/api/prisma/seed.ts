import { hash } from 'bcryptjs'
import { faker } from '@faker-js/faker'

import { PrismaClient } from '@prisma/client'
import { createMinOrganization, createUser } from '@prisma/client/sql'

const prisma = new PrismaClient()

async function seed() {
    const passwordHash = await hash('123456', 1)

    const geradorLoginUsuario = await prisma.seedUserLogin.findFirst({
      where: {
        id: 1,
      }
    })

    const geradorCodigoEmpresa = await prisma.seedOrganization.findFirst({
      where: {
        id: 1,
      }
    })

    const usuario1 = await prisma.$queryRawTyped(createUser(
      'Fabiano',
      'fabiano@ambientalreciclagem.com.br',
      passwordHash,
      geradorLoginUsuario?.nextValLogin ?? 10000
    ))

    console.log('Usuário 1: ', usuario1)
    
    const usuario2 = await prisma.$queryRawTyped(createUser(
      'Josafa',
      'josafa.lopes@gmail.com',
      passwordHash,
      geradorLoginUsuario?.nextValLogin ?? 10000
    ))
    
    console.log('Usuário 2: ', usuario2)

    const createdUser1 = await prisma.user.findFirst({
      where: {
        email: 'fabiano@ambientalreciclagem.com.br',
      }
    })
    
    const createdUser2 = await prisma.user.findFirst({
      where: {
        email: 'josafa.lopes@gmail.com',
      }
    })

    if (createdUser1) {
      const org = await prisma.$queryRawTyped(createMinOrganization(
        '23456789100050', 
        'Ambiental Reciclagem', 
        createdUser1.id,
        geradorCodigoEmpresa?.nextValOrg ?? 100000
      ))

      console.log('Organização: ', org)

      const createdOrg = await prisma.organization.findFirst({
        where: {
          cpfCnpj: '23456789100050'
        }
      })

      if (createdOrg) {
        const member1 = await prisma.member.create({
          data: {
            name: 'Fabiano de Melo',
            userId: createdUser1.id,
            organizationId: createdOrg.id,
            role: 'ADMIN',
          },
        })

        console.log('Membro 1: ', member1)

         if (createdUser2) {
           const member2 = await prisma.member.create({
            data: {
              name: 'Fabiano de Melo',
              userId: createdUser2.id,
              organizationId: createdOrg.id,
              role: 'MEMBER',
            },
          })

          console.log('Membro 2: ', member2)

         }
      }
    }
}
    
seed().then(() => {
  console.log('Database seeded!')
})
