-- PHP Refactoring Tools
-- <leader>p = [p]hpactor (só em buffers PHP). <leader>pm abre o menu com tudo.

local function k(lhs, rhs, desc, mode)
  return { lhs, rhs, desc = desc, mode = mode or 'n', ft = 'php' }
end

return {
  'phpactor/phpactor',
  build = 'composer install --no-dev --optimize-autoloader',
  ft = 'php',
  keys = {
    k('<Leader>pm', '<cmd>PhpactorContextMenu<CR>', 'Menu de contexto'),
    k('<Leader>pn', '<cmd>PhpactorClassNew<CR>', 'Nova classe'),
    k('<Leader>pi', '<cmd>call phpactor#ImportClass()<CR>', 'Importar classe (use)'),
    k('<Leader>pI', '<cmd>call phpactor#ImportMissingClasses()<CR>', 'Importar classes faltantes'),
    k('<Leader>pe', '<cmd>PhpactorClassExpand<CR>', 'Expandir para FQCN'),
    k('<Leader>pt', '<cmd>call phpactor#Transform()<CR>', 'Transformações (construtor, implementar contrato...)'),
    k('<Leader>pv', '<cmd>call phpactor#ChangeVisibility()<CR>', 'Alternar visibilidade'),
    k('<Leader>pa', '<cmd>call phpactor#GenerateAccessors()<CR>', 'Gerar getters'),
    k('<Leader>pA', '<cmd>call phpactor#GenerateMutators()<CR>', 'Gerar setters'),
    k('<Leader>py', '<cmd>call phpactor#CopyFullClassName()<CR>', 'Copiar FQCN da classe'),
    k('<Leader>pM', '<cmd>call phpactor#MoveFile()<CR>', 'Mover classe (atualiza referências)'),
    k('<Leader>pC', '<cmd>call phpactor#CopyFile()<CR>', 'Copiar classe'),
    k('<Leader>pc', '<cmd>call phpactor#ExtractConstant()<CR>', 'Extrair constante'),
    k('<Leader>pE', ":<C-u>call phpactor#ExtractMethod('v')<CR>", 'Extrair método', 'x'),
    k('<Leader>px', ":<C-u>call phpactor#ExtractExpression('v')<CR>", 'Extrair expressão p/ variável', 'x'),
  },
}
