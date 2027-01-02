-- GrevingShop: Artikel auf eine andere Liste verschieben (ab Version 47). Mehrfach ausführbar.
-- Erlaubt angemeldeten Familienkonten nur die Änderung der Listenzuordnung. Die vorhandenen
-- Regeln prüfen dabei Quelle und Ziel: Fremde private Listen bleiben unerreichbar.
-- Voraussetzung: supabase-private-lists.sql.
begin;
grant update(list_id) on public.shopping_items to authenticated;
notify pgrst, 'reload schema';
commit;
