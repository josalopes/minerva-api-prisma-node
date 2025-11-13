import 'fastify'

// import { Member, Organization } from '@prisma/client'
import { Member, Organization } from '@prisma/client'
declare module 'fastify' {
    export interface FastifyRequest {
        getCurrentUserid(): Promise<int>
        getUserMembership(slug: string): Promise<{ organization: Organization, membership: Member}>
    }
}