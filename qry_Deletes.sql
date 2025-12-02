-- Remover pagamento de um mês
Delete From Pagamento
 Where FuncionarioID = 1 
   And MesReferencia = '2025-11';
Go

-- Remover movimento específico
Delete From Movimento
 Where ID_Movimento = 2;
Go

-- Remover funcionário (após remover pagamentos e movimentos)
Delete From Movimento 
 Where FuncionarioID = 2;
Go

Delete From Pagamento 
 Where FuncionarioID = 2;
Go

Delete From Funcionario 
 Where ID_Funcionario = 2;
Go