-- Execute após prisma migrate dev para reforçar a integridade dos horários.
-- Requer PostgreSQL e extensão btree_gist.
CREATE EXTENSION IF NOT EXISTS btree_gist;
ALTER TABLE "Appointment" ADD CONSTRAINT "appointment_no_overlapping_confirmed" EXCLUDE USING gist (tstzrange("startsAt", "endsAt", '[)') WITH &&) WHERE (status IN ('CONFIRMED','COMPLETED'));
ALTER TABLE "BlockedTime" ADD CONSTRAINT "blocked_time_no_overlap" EXCLUDE USING gist (tstzrange("startsAt", "endsAt", '[)') WITH &&);
