-- Inserindo cargos
If Not Exists (Select NomeCargo From Cargo Where NomeCargo = 'Assistente' And Departamento = 'Operacional')
	Begin
		Insert Into Cargo (NomeCargo, Departamento)
		Values ('Assistente', 'Operacional');
	End
Go

If Not Exists (Select NomeCargo From Cargo Where NomeCargo = 'Analista' And Departamento = 'RH')
	Begin
		Insert Into Cargo (NomeCargo, Departamento)
		Values ('Analista', 'RH');
	End
Go

If Not Exists (Select NomeCargo From Cargo Where NomeCargo = 'Gerente' And Departamento = 'Administrativo')
	Begin
		Insert Into Cargo (NomeCargo, Departamento)
		Values ('Gerente', 'Administrativo');
	End
Go

-- Inserindo níveis salariais
If Not Exists (Select Nivel From NivelSalarial Where Nivel = 'A')
	Begin
		Insert Into NivelSalarial (Nivel, SalarioBase)
		Values ('A', 1800.00);
	End
Go

If Not Exists (Select Nivel From NivelSalarial Where Nivel = 'B')
	Begin
		Insert Into NivelSalarial (Nivel, SalarioBase)
		Values ('B', 2500.00);
	End
Go

If Not Exists (Select Nivel From NivelSalarial Where Nivel = 'C')
	Begin
		Insert Into NivelSalarial (Nivel, SalarioBase)
		Values ('C', 3500.00);
	End
Go

-- Inserindo funcionários
If Not Exists (Select CPF From Funcionario Where CPF = '12345678901')
	Begin
		Insert Into Funcionario (Nome, CPF, DataAdmissao, CargoID, NivelSalarialID)
		Values ('Ana Julia', '12345678901', '2025-10-05', 1, 2);
	End 
Go

If Not Exists (Select CPF From Funcionario Where CPF = '98765432100')
	Begin
		Insert Into Funcionario (Nome, CPF, DataAdmissao, CargoID, NivelSalarialID)
		Values ('Marcos Paulo', '98765432100', '2025-01-10', 2, 3);
	End 
Go     

-- Inserindo pagamentos
If Not Exists (Select MesReferencia From Pagamento Where FuncionarioID = 1 And MesReferencia = '2025-10')
	Begin
		Insert Into Pagamento (FuncionarioID, MesReferencia, ValorPago)
		Values (1, '2025-10', 2150.00);
	End
Go

If Not Exists (Select MesReferencia From Pagamento Where FuncionarioID = 1 And MesReferencia = '2025-11')
	Begin
		Insert Into Pagamento (FuncionarioID, MesReferencia, ValorPago)
		Values (1, '2025-11', 2500.00);
	End
Go

If Not Exists (Select MesReferencia From Pagamento Where FuncionarioID = 2 And MesReferencia = '2025-10')
	Begin
		Insert Into Pagamento (FuncionarioID, MesReferencia, ValorPago)
		Values (2, '2025-10', 3500.00);
	End
Go  
       

-- Inserindo movimentos
If Not Exists (Select TipoMovimento From Movimento Where FuncionarioID = 1 And TipoMovimento = 'Admissão')
	Begin
		Insert Into Movimento (FuncionarioID, TipoMovimento, DataMovimento)
		Values (1, 'Admissão', '2025-10-05');
	End
Go

If Not Exists (Select TipoMovimento From Movimento Where FuncionarioID = 1 And TipoMovimento = 'Mensal')
	Begin
		Insert Into Movimento (FuncionarioID, TipoMovimento, DataMovimento)
		Values (1, 'Mensal', '2025-11-30');
	End
Go

If Not Exists (Select TipoMovimento From Movimento Where FuncionarioID = 2 And TipoMovimento = 'Admissão')
	Begin
		Insert Into Movimento (FuncionarioID, TipoMovimento, DataMovimento)
		Values (2, 'Admissão', '2025-01-10');
	End
Go  