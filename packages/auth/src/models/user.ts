import { z } from 'zod'

import { roleSchema } from "../roles"

export const userSchema = z.object({
    id: z.int(),
    role: roleSchema,
})

export type User = z.infer<typeof userSchema>
