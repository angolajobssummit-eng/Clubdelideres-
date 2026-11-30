-- Dados actuais do clube (para instalar numa base de dados nova, depois de schema.sql)
set search_path = cgl, public;
update definicoes set valor = valor || '{"whatsapp":"+244 922 812 224","instrucoes":"Peça os dados bancários pelo WhatsApp +244 922 812 224. Depois de pagar, anexe o comprovativo na sua área de membro ou envie-o pelo WhatsApp. O clube confirma o pagamento em até 48 horas."}'::jsonb where chave = 'pagamento';
update definicoes set valor = valor || '{"telefone":"+244 922 812 224"}'::jsonb where chave = 'site';
insert into definicoes (chave, valor) values ('limite', '{"max":100,"ate":"2028-11-26"}'::jsonb) on conflict (chave) do update set valor = excluded.valor;
delete from direccao;
insert into direccao (nome, cargo, orgao, organizacao, foto, ordem) values
 ('David Moma', 'Fundador · Director Nacional de Projectos, Comunicação, Marketing e Parcerias Estratégicas', 'Fundador', 'Luadeira Digital Angola', 'img/david-moma.jpg', 1),
 ('Dra. Laurinda Macedo', 'Presidente da Assembleia Geral', 'Mesa da Assembleia Geral', '', '', 10),
 ('Victorina Cuanga', 'Presidente do Conselho Fiscal', 'Conselho Fiscal', '', '', 20),
 ('Lídia Amões', 'Vogal do Conselho Fiscal', 'Conselho Fiscal', '', '', 21),
 ('Beatriz Alexandre Silva', 'Presidente da Direcção', 'Direcção', '', '', 30),
 ('Indira Soares', 'Vice-Presidente para Assuntos Estratégicos e Projectos', 'Direcção', '', '', 31),
 ('Natacha Massano', 'Vice-Presidente para o Sector Económico e Social', 'Direcção', '', '', 32),
 ('Lígia Fraga', 'Secretária-Geral', 'Direcção', '', '', 33);

-- Quotas anuais (mínimo 5 000 000 Kz), só para CEOs e líderes políticos
update definicoes set valor = '[
  {"id":"executivo","nome":"Membro Executivo","descricao":"Para CEOs, PCAs, administradores e fundadores à frente de empresas e grupos económicos.","valor":5000000,"periodo":"anual"},
  {"id":"estado","nome":"Membro de Estado","descricao":"Para ministros, secretários de Estado, deputados, governadores, diplomatas e dirigentes políticos.","valor":5000000,"periodo":"anual"},
  {"id":"presidencial","nome":"Círculo Presidencial","descricao":"Lugar reservado nos jantares restritos, nas mesas com chefes de Estado e de Governo e nas delegações internacionais do clube.","valor":10000000,"periodo":"anual"},
  {"id":"corporativo","nome":"Membro Corporativo","descricao":"Para grupos empresariais e instituições: até três representantes de topo e presença institucional nos encontros do clube.","valor":20000000,"periodo":"anual"}
]'::jsonb where chave = 'planos';

-- Membros fundadores (fotografias no armazenamento cgl-publico/direccao/)
alter table direccao add column if not exists fundador boolean not null default false;
alter table direccao add column if not exists visivel boolean not null default true;
delete from direccao;
insert into direccao (nome, cargo, orgao, organizacao, foto, ordem, fundador) values
 ('David Moma', 'Director Nacional de Projectos, Comunicação, Marketing e Parcerias Estratégicas', 'Fundador', 'Luadeira Digital Angola', 'direccao/david-moma.jpg', 1, true),
 ('Dra. Laurinda Macedo', 'Presidente da Assembleia Geral', 'Mesa da Assembleia Geral', '', 'direccao/laurinda-macedo.jpg', 10, true),
 ('Dra. Victorina Cuanga', 'Presidente do Conselho Fiscal', 'Conselho Fiscal', '', 'direccao/victorina-cuanga.jpg', 20, true),
 ('Dra. Lídia Amões', 'Vogal do Conselho Fiscal', 'Conselho Fiscal', '', 'direccao/lidia-amoes.jpg', 21, true),
 ('Dra. Beatriz Alexandre Silva', 'Presidente da Direcção', 'Direcção', '', 'direccao/beatriz-silva.jpg', 30, true),
 ('Dra. Indira Soares', 'Vice-Presidente para Assuntos Estratégicos e Projectos', 'Direcção', '', '', 31, true),
 ('Dra. Natacha Massano', 'Vice-Presidente para o Sector Económico e Social', 'Direcção', '', 'direccao/natacha-massano.jpg', 32, true),
 ('Dra. Lígia Fraga', 'Secretária-Geral', 'Direcção', '', 'direccao/ligia-fraga.jpg', 33, true);
