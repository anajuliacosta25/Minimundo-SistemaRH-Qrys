-- Atualizar cargo do funcionário
Update Funcionario
	 Set CargoID = 2
 Where ID_Funcionario = 1;
Go

-- Atualizar valor pago em um mês específico
Update Pagamento
	 Set ValorPago = 2600.00
 Where FuncionarioID = 1 
   And MesReferencia = '2025-11';
Go

-- Atualizar departamento
Update Cargo
   Set Departamento = 'Financeiro'
 Where ID_Cargo = 3;
Go