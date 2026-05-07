curso(cc,nc).
curso(1,informatica).
curso(2,eletro_eletronica).

materia(cm,nm,am).
materia(1,tecnicas_de_programacao,8).
materia(2,programacao_orientada_a_objetos,5).
materia(3,estruturas_de_dados,4).
materia(4,topicos_em_metodologias_de_programacao,3).
materia(5,circuitos_eletricos,4).
materia(6,eletronica_digital,5).
materia(7,arquitetura_computadores,6).
materia(8,microcontroladores,4).

curriculo(cc,[cm1,cm2,...,cmn]).
curriculo(1,[1,2,3,4]).
curriculo(2,[5,6,7,8]).

aluno(ra,na).
aluno(12808,jose).
aluno(12080,marcos).
aluno(12909,joao).
aluno(12090,ana).

cursa(ra,na).
cursa(12909,1).
cursa(12080,2).
cursa(12090,2).

historico(ra,[i1,i2,...,in]).
historico(12808,[item(1,1,2012,3.0,0.77),item(1,2,2013,6.5,0.90),item(5,1,2014,8.0,0.80)]).
historico(12909,[item(1,1,2012,7.0,0.80),item(2,2,2013,8.5,0.80),item(3,1,2014,5.0,0.75),item(4,1,2014,8.0,0.80)]).
historico(12080,[item(5,1,2012,6.0,0.70),item(5,2,2013,7.5,0.90),item(6,1,2014,5.0,0.90)]).
historico(12090,[item(7,1,2012,6.0,0.75),item(8,2,2014,8.0,0.89)]).

% Exercício 1
passou(RA,CM):-historico(RA,L),passou_lista(L,CM).
passou_lista([item(CM,_,_,NOTA,FREQ)|_],CM):-NOTA >=5.0,FREQ >=0.75.
passou_lista([item(CM,_,_,NOTA,FREQ)|R],CM) :-(NOTA < 5.0 ; FREQ < 0.75),passou_lista(R,CM).
passou_lista([item(CM2,_,_,_,_)|R],CM) :-CM \== CM2,passou_lista(R,CM).

verifica_todas([],_).
verifica_todas([CM|R],RA):-passou(RA,CM),verifica_todas(R,RA).
concluiu(RA,CC):-curriculo(CC,MAT),verifica_todas(MAT,RA).

% Exercício 2
falta(RA,CC,OQUE):-curriculo(CC,L),falta_lista(RA,L,OQUE).

falta_lista(_,[],[]).
falta_lista(RA,[CM|R],[N|NR]):- \+ passou(RA,CM),materia(CM,N,_),falta_lista(RA,R,NR).
falta_lista(RA,[CM|R],NR):-passou(RA,CM),falta_lista(RA,R,NR).

% Exercício 3
extra(RA,CC,QUAIS):-historico(RA,L),curriculo(CC,LM),extra_lista(L,LM,QUAIS).
extra_lista([],_,[]).
extra_lista([item(CM,_,_,_,_)|R],LM,[N|NR]):- \+ tem(CM,LM),materia(CM,N,_),extra_lista(R,LM,NR).
extra_lista([item(CM,_,_,_,_)|R],LM,NR):- tem(CM,LM),extra_lista(R,LM,NR).

% Predicado auxiliar para percorrer listas do exercício 3
tem(E,[E|_]).
tem(E,[P|R]) :- E \== P, tem(E,R).

% Exercício 4
jafoi(CC,RA,QUANTO):-curriculo(CC,LM),qtselementos(LM,QTDM),conta_passou(LM,RA,QTDP),QUANTO is (QTDP/QTDM)*100.

conta_passou([], _, 0).
conta_passou([CM|R],RA,QTDP):-passou(RA,CM),conta_passou(R,RA,QTDR),QTDP is QTDR+1.
conta_passou([CM|R],RA,QTDP):- \+ passou(RA,CM),conta_passou(R,RA,QTDP).

% Predicado auxiliar para somar elementos da lista do exercício 4
qtselementos([],0).
qtselementos([_|R],QTD):-qtselementos(R,QTDR),QTD is QTDR+1.