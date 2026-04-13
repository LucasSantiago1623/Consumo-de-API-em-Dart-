1 - TheSportsDB https://www.thesportsdb.com/api/v1/json/3/search_all_teams.php?s=Soccer&c=Switzerland
2 - A resposta da API não entregou a lista diretamente no início ([ ]). Os dados vieram dentro de uma chave chamada teams. Cada objeto dentro de teams é um time com vários campos. O método Liga.fromJson() lê os campos relevantes de cada objeto.
3 - O item é apagado de verdade porque o arquivo é reescrito por completo
com a versão atualizada da lista (sem o item removido).
4 - Não, o item deletado não volta após fechar e reabrir o programa,
desde que a sincronização seja removida ou o arquivo já exista.
Porém, como o programa sempre sincroniza com a API ao iniciar (sincronizar()
é chamada no main()), o arquivo backup_api.json é sobrescrito a cada
execução com os dados frescos da internet — fazendo com que todos os times
voltem.