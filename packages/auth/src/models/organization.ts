import { z } from 'zod'

export const organizationSchema = z.object({
    __typename: z.literal('Organization').default('Organization'),
    id: z.int(),
    ownerId: z.int(),
})

export type Organization = z.infer<typeof organizationSchema>
