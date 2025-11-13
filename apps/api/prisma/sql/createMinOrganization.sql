-- @param {String} $1:cnpj
-- @param {String} $2:nome
-- @param {Int} $3:ownerId
-- @param {Int} $4:orgRootSeed

insert into organization (
    cpf_cnpj, 
    nome,
    user_id,
    slug
)
values (
    $1,
    $2,
    $3,
    $4 + nextval('seed_org')
)
