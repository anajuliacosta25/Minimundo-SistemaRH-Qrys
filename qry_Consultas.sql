-- Lista de Funcionários com Cargo e Nível Salarial
Select f.ID_Funcionario
     , f.Nome
		 , f.CPF
		 , c.NomeCargo
		 , c.Departamento
		 , n.Nivel
		 , n.SalarioBase

	From Funcionario        As f
 Inner Join Cargo         As c On f.CargoID = c.ID_Cargo
 Inner Join NivelSalarial As n On f.NivelSalarialID = n.ID_Nivel;
Go

-- Pagamentos Mensais
Select f.Nome
     , p.MesReferencia
		 , p.ValorPago

	From Pagamento        As p
 Inner Join Funcionario As f On p.FuncionarioID = f.ID_Funcionario
 Order By f.Nome, p.MesReferencia;
Go

-- Movimentações (Admissão, Demissão, Mensal)
Select f.Nome
     , m.TipoMovimento
		 , m.DataMovimento

	From Movimento        As m
 Inner Join Funcionario As f On m.FuncionarioID = f.ID_Funcionario
 Order By Nome, m.DataMovimento;
Go

-- Valor Total Pago por Mês
Select MesReferencia
     , SUM(ValorPago) AS TotalPago

	From Pagamento
 Group By MesReferencia
 Order By MesReferencia;
Go

-- Funcionários Ativos
Select Nome
     , CPF
		 , DataAdmissao

	From Funcionario
 Where DataDemissao Is Null;
Go

-- Funcionários Demitidos
Select Nome
     , CPF
		 , DataDemissao

	From Funcionario
 Where DataDemissao Is Not Null;
Go

-- Historio Completo de Funcionario
Select f.Nome
		 , c.NomeCargo
		 , n.Nivel
		 , p.MesReferencia
		 , p.ValorPago
		 , m.TipoMovimento
		 , m.DataMovimento

	From Funcionario        As f
 Inner Join Cargo         As c On f.CargoID = c.ID_Cargo
 Inner Join NivelSalarial As n On f.NivelSalarialID = n.ID_Nivel
 Inner Join Movimento     As m On f.ID_Funcionario  = m.FuncionarioID 
  Left Join Pagamento     As p On f.ID_Funcionario  = p.FuncionarioID And p.MesReferencia = Format(m.DataMovimento,'yyyy-MM')
 Where f.ID_Funcionario = 1
 Order By m.DataMovimento;
Go