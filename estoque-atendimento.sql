-- BarberOS — Produtos vendidos no atendimento
-- Execute UMA vez no Supabase SQL Editor: https://supabase.com/dashboard/project/seyadufuohsbpcqaguig/sql
-- Nao apaga nem altera dados existentes: so cria duas colunas novas em appointments.

-- Produtos adicionados pelo barbeiro na tela do agendamento:
-- [{"product_id": "...", "name": "Pomada", "price": 35, "qty": 1}, ...]
ALTER TABLE appointments ADD COLUMN IF NOT EXISTS products_json jsonb NOT NULL DEFAULT '[]'::jsonb;

-- true depois que a venda foi registrada (baixa no estoque + product_movements 'saida').
-- Evita contar a venda duas vezes (Marcar como Feito e depois Encerrar).
ALTER TABLE appointments ADD COLUMN IF NOT EXISTS products_sold boolean NOT NULL DEFAULT false;
