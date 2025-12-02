If Not Exists (Select ID From SysObjects Where name = 'Cargo')
	Begin
		Create Table Cargo(
					 ID_Cargo		  Int Identity(1,1) Primary Key
				 , NomeCargo		VarChar(100)	Not Null
				 , Departamento VarChar(100)	Not Null);
	End
Go

If Not Exists (Select ID From SysObjects Where name = 'NivelSalarial')
	Begin
		Create Table NivelSalarial(
					 ID_Nivel		 Int Identity(1,1) Primary Key
				 , Nivel			 VarChar(10)		Not Null
				 , SalarioBase Decimal(10,2)	Not Null);
	End
Go

If Not Exists (Select ID From SysObjects Where name = 'Funcionario')
	Begin
		Create Table Funcionario(
					 ID_Funcionario  Int Identity(1,1) Primary Key
				 , Nome            VarChar(150)	Not Null
				 , CPF						 Char(11)			Not Null Unique
				 , DataAdmissao		 Date					Not Null
				 , DataDemissao		 Date					Null
				 , CargoID				 Int					Not Null
				 , NivelSalarialID Int					Not Null
			
				 , Foreign Key (CargoID) References Cargo(ID_Cargo)
				 , Foreign Key (NivelSalarialID) References NivelSalarial(ID_Nivel));
	End
Go

If Not Exists (Select ID From SysObjects Where name = 'Pagamento')
	Begin
		Create Table Pagamento(
					 ID_Pagamento		Int Identity(1,1) Primary Key
				 , FuncionarioID	Int							Not Null
				 , MesReferencia	Char(7)					Not Null
				 , ValorPago			Decimal(10,2)		Not Null
		 
				 , Foreign Key (FuncionarioID) References Funcionario(ID_Funcionario));
	End
Go

If Not Exists (Select ID From SysObjects Where name = 'Movimento')
	Begin
		Create Table Movimento(
					 ID_Movimento		Int Identity(1,1) Primary Key
				 , FuncionarioID	Int
				 , TipoMovimento	VarChar(20)
				 , DataMovimento	Date
		 
				 , Foreign Key (FuncionarioID) References Funcionario(ID_Funcionario));
	End
Go