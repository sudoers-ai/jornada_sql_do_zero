# s2: so os Acessorios subiram 10%, uma vez; o resto igual; o script continua em transacao, com WHERE e COMMIT
precisa_banco
confere_base
[ "$(sql "SELECT to_regclass('chamados.precos') IS NOT NULL")" = t ] || recusa "A tabela chamados.precos sumiu: abra o chamado de novo (make cenario c=s2)."
r=$(sql "SELECT count(n.id_produto),
                count(*) FILTER (WHERE n.preco <> o.preco),
                count(*) FILTER (WHERE o.categoria <> 'Acessórios' AND n.preco <> o.preco),
                count(*) FILTER (WHERE o.categoria = 'Acessórios' AND n.preco = round(o.preco * 1.10, 2)),
                count(*) FILTER (WHERE o.categoria = 'Acessórios')
         FROM produtos o LEFT JOIN chamados.precos n ON n.id_produto = o.id_produto" | tr '|' ' ')
set -- $r
linhas=$1; mudaram=$2; fora=$3; certos=$4; acess=$5
volta="Para a tabela voltar a ser como era: make cenario c=s2 (o seu script fica em chamados/s2.anterior.sql)"
if [ "$linhas" != 20 ]; then falhou "a tabela chamados.precos devia ter os 20 produtos, e tem $linhas. $volta"
elif [ "$fora" -gt 0 ]; then falhou "$(plural "$fora" "produto que não é Acessório mudou" "produtos que não são Acessórios mudaram") de preço: o UPDATE pegou mais do que devia. $volta"
elif [ "$mudaram" = 0 ]; then falhou "nenhum preço mudou ainda: o script termina com ROLLBACK, o ensaio. Quando o UPDATE mudar só os Acessórios, troque o ROLLBACK por COMMIT e rode uma vez"
elif [ "$certos" != "$acess" ]; then falhou "os Acessórios mudaram, mas não exatamente 10% (o reajuste rodou duas vezes?). $volta"
else passou "só os $acess Acessórios subiram 10%; os outros $((20 - acess)) produtos estão com o preço de antes"; fi
script=$(sed -e 's/--.*$//' chamados/s2.sql 2>/dev/null | tr 'A-Z\n' 'a-z ')
upd=$(printf '%s' "$script" | grep -oE '(^|[^a-z_])update[^;]*' | head -1)
if ! printf '%s' "$script" | grep -qE '(^|[^a-z_])(begin|start transaction)([^a-z_]|$)'; then
  falhou "o chamados/s2.sql precisa continuar dentro de uma transação (BEGIN no começo): é o script que o Financeiro vai guardar"
elif [ -z "$upd" ]; then
  falhou "o chamados/s2.sql perdeu o UPDATE do reajuste: é o script que o Financeiro vai guardar"
elif ! printf '%s' "$upd" | grep -qE '[^a-z_]where[^a-z_]'; then
  falhou "o UPDATE do chamados/s2.sql ainda está sem WHERE: o Financeiro vai guardar este script, e ele precisa mexer só nos Acessórios"
elif ! printf '%s' "$script" | grep -qE '(^|[^a-z_])commit([^a-z_]|$)'; then
  falhou "o chamados/s2.sql ainda termina com ROLLBACK: o script que o Financeiro vai guardar precisa do COMMIT no fim"
else passou "o chamados/s2.sql roda em transação, com o WHERE e o COMMIT"; fi
