-- MY EMPIRE Database Schema
-- Free-tier Supabase PostgreSQL
-- Run this in the Supabase SQL Editor

-- Enable UUID extension
create extension if not exists "uuid-ossp";

-- ============================================
-- PROFILES
-- ============================================
create table profiles (
  id uuid references auth.users on delete cascade primary key,
  email text,
  full_name text,
  avatar_url text,
  location text default 'Algeria',
  timezone text default 'Africa/Algiers',
  language text default 'en',
  theme text default 'dark',
  dashboard_config jsonb default '[]'::jsonb,
  monthly_income_target numeric default 10000,
  created_at timestamp with time zone default now(),
  updated_at timestamp with time zone default now()
);

alter table profiles enable row level security;

create policy "Users can view own profile" on profiles
  for select using (auth.uid() = id);

create policy "Users can update own profile" on profiles
  for update using (auth.uid() = id);

create policy "Users can insert own profile" on profiles
  for insert with check (auth.uid() = id);

-- ============================================
-- SETTINGS
-- ============================================
create table settings (
  id uuid references auth.users on delete cascade primary key,
  ai_permissions jsonb default '{}'::jsonb,
  notifications_enabled boolean default true,
  email_notifications boolean default false,
  backup_schedule_hours integer default 24,
  brand_name text default 'MY EMPIRE',
  brand_logo_url text,
  primary_color text default '#800020',
  secondary_color text default '#B57EDC',
  accent_color text default '#D4A843',
  created_at timestamp with time zone default now(),
  updated_at timestamp with time zone default now()
);

alter table settings enable row level security;

create policy "Users can view own settings" on settings
  for select using (auth.uid() = id);

create policy "Users can update own settings" on settings
  for update using (auth.uid() = id);

-- ============================================
-- GOALS & VISION
-- ============================================
create type goal_level as enum ('vision', 'annual', 'quarterly', 'monthly', 'weekly', 'daily');

create table goals (
  id uuid default uuid_generate_v4() primary key,
  user_id uuid references auth.users on delete cascade not null,
  parent_id uuid references goals(id) on delete set null,
  title text not null,
  description text,
  level goal_level not null default 'daily',
  category text,
  start_date date,
  end_date date,
  status text default 'active',
  progress_pct integer default 0 check (progress_pct between 0 and 100),
  success_metric text,
  actual_result text,
  time_invested_minutes integer default 0,
  consistency_score numeric default 0,
  financial_return numeric default 0,
  planned_vs_actual text,
  created_at timestamp with time zone default now(),
  updated_at timestamp with time zone default now()
);

alter table goals enable row level security;

create policy "Users can manage own goals" on goals
  for all using (auth.uid() = user_id);

create table milestones (
  id uuid default uuid_generate_v4() primary key,
  goal_id uuid references goals(id) on delete cascade not null,
  title text not null,
  description text,
  due_date date,
  status text default 'pending',
  created_at timestamp with time zone default now(),
  updated_at timestamp with time zone default now()
);

alter table milestones enable row level security;

create policy "Users can manage own milestones" on milestones
  for all using (
    exists (select 1 from goals where id = goal_id and user_id = auth.uid())
  );

-- ============================================
-- TASKS & HABITS
-- ============================================
create type priority_level as enum ('low', 'medium', 'high', 'urgent');

create table tasks (
  id uuid default uuid_generate_v4() primary key,
  user_id uuid references auth.users on delete cascade not null,
  goal_id uuid references goals(id) on delete set null,
  project_id uuid,
  title text not null,
  description text,
  priority priority_level default 'medium',
  category text,
  due_date timestamp with time zone,
  status text default 'pending',
  recurrence_rule text,
  notes text,
  attachments text[],
  completed_at timestamp with time zone,
  created_at timestamp with time zone default now(),
  updated_at timestamp with time zone default now()
);

alter table tasks enable row level security;

create policy "Users can manage own tasks" on tasks
  for all using (auth.uid() = user_id);

create table habits (
  id uuid default uuid_generate_v4() primary key,
  user_id uuid references auth.users on delete cascade not null,
  title text not null,
  category text,
  frequency text default 'daily',
  start_date date,
  end_date date,
  streak_count integer default 0,
  completion_pct numeric default 0 check (completion_pct between 0 and 100),
  created_at timestamp with time zone default now(),
  updated_at timestamp with time zone default now()
);

alter table habits enable row level security;

create policy "Users can manage own habits" on habits
  for all using (auth.uid() = user_id);

create table habit_logs (
  id uuid default uuid_generate_v4() primary key,
  habit_id uuid references habits(id) on delete cascade not null,
  log_date date not null,
  completed boolean default false,
  notes text,
  created_at timestamp with time zone default now(),
  unique(habit_id, log_date)
);

alter table habit_logs enable row level security;

create policy "Users can manage own habit logs" on habit_logs
  for all using (
    exists (select 1 from habits where id = habit_id and user_id = auth.uid())
  );

-- ============================================
-- PROJECTS & BUSINESS
-- ============================================
create type project_status as enum ('idea', 'research', 'planning', 'execution', 'launch', 'marketing', 'growth', 'completed', 'archived');

create table projects (
  id uuid default uuid_generate_v4() primary key,
  user_id uuid references auth.users on delete cascade not null,
  title text not null,
  category text,
  description text,
  status project_status default 'idea',
  budget numeric default 0,
  revenue numeric default 0,
  profit numeric default 0,
  start_date date,
  target_date date,
  kanban_column text default 'todo',
  time_spent_minutes integer default 0,
  created_at timestamp with time zone default now(),
  updated_at timestamp with time zone default now()
);

alter table projects enable row level security;

create policy "Users can manage own projects" on projects
  for all using (auth.uid() = user_id);

create table project_tasks (
  id uuid default uuid_generate_v4() primary key,
  project_id uuid references projects(id) on delete cascade not null,
  task_id uuid references tasks(id) on delete cascade,
  title text not null,
  status text default 'pending',
  due_date timestamp with time zone,
  created_at timestamp with time zone default now()
);

alter table project_tasks enable row level security;

create policy "Users can manage own project tasks" on project_tasks
  for all using (
    exists (select 1 from projects where id = project_id and user_id = auth.uid())
  );

-- ============================================
-- FINANCE
-- ============================================
create table financial_accounts (
  id uuid default uuid_generate_v4() primary key,
  user_id uuid references auth.users on delete cascade not null,
  name text not null,
  currency text default 'USD',
  balance numeric default 0,
  account_type text,
  created_at timestamp with time zone default now()
);

alter table financial_accounts enable row level security;

create policy "Users can manage own financial accounts" on financial_accounts
  for all using (auth.uid() = user_id);

create table transactions (
  id uuid default uuid_generate_v4() primary key,
  account_id uuid references financial_accounts(id) on delete cascade not null,
  amount numeric not null,
  currency text default 'USD',
  type text check (type in ('income', 'expense')),
  category text,
  description text,
  transaction_date timestamp with time zone default now(),
  receipt_url text,
  created_at timestamp with time zone default now()
);

alter table transactions enable row level security;

create policy "Users can manage own transactions" on transactions
  for all using (
    exists (select 1 from financial_accounts where id = account_id and user_id = auth.uid())
  );

create table budgets (
  id uuid default uuid_generate_v4() primary key,
  user_id uuid references auth.users on delete cascade not null,
  category text not null,
  amount numeric not null,
  period_start date,
  period_end date,
  created_at timestamp with time zone default now()
);

alter table budgets enable row level security;

create policy "Users can manage own budgets" on budgets
  for all using (auth.uid() = user_id);

-- ============================================
-- CAREER & OPPORTUNITIES
-- ============================================
create type opportunity_status as enum ('saved', 'researching', 'preparing', 'submitted', 'interview', 'accepted', 'rejected', 'expired');

create table opportunities (
  id uuid default uuid_generate_v4() primary key,
  user_id uuid references auth.users on delete cascade not null,
  title text not null,
  organization text,
  category text,
  country text,
  location text,
  description text,
  eligibility text,
  required_qualifications text,
  required_documents text[],
  compensation text,
  application_deadline date,
  official_source text,
  application_url text,
  discovery_date date default current_date,
  status opportunity_status default 'saved',
  notes text,
  follow_up_date date,
  created_at timestamp with time zone default now(),
  updated_at timestamp with time zone default now()
);

alter table opportunities enable row level security;

create policy "Users can manage own opportunities" on opportunities
  for all using (auth.uid() = user_id);

-- ============================================
-- EDUCATION & LEARNING
-- ============================================
create table learning_paths (
  id uuid default uuid_generate_v4() primary key,
  user_id uuid references auth.users on delete cascade not null,
  title text not null,
  area text,
  description text,
  weekly_hours numeric default 0,
  created_at timestamp with time zone default now()
);

alter table learning_paths enable row level security;

create policy "Users can manage own learning paths" on learning_paths
  for all using (auth.uid() = user_id);

create table courses (
  id uuid default uuid_generate_v4() primary key,
  learning_path_id uuid references learning_paths(id) on delete cascade not null,
  title text not null,
  type text,
  provider text,
  progress_pct integer default 0 check (progress_pct between 0 and 100),
  completion_date date,
  score numeric,
  certificate_url text,
  created_at timestamp with time zone default now()
);

alter table courses enable row level security;

create policy "Users can manage own courses" on courses
  for all using (
    exists (select 1 from learning_paths where id = learning_path_id and user_id = auth.uid())
  );

-- ============================================
-- LANGUAGES
-- ============================================
create type language_skill as enum ('reading', 'listening', 'speaking', 'writing');

create table language_sessions (
  id uuid default uuid_generate_v4() primary key,
  user_id uuid references auth.users on delete cascade not null,
  language text not null,
  skill language_skill not null,
  planned_hours numeric default 0,
  completed_hours numeric default 0,
  session_date date default current_date,
  notes text,
  created_at timestamp with time zone default now()
);

alter table language_sessions enable row level security;

create policy "Users can manage own language sessions" on language_sessions
  for all using (auth.uid() = user_id);

-- ============================================
-- HEALTH & FITNESS
-- ============================================
create table workouts (
  id uuid default uuid_generate_v4() primary key,
  user_id uuid references auth.users on delete cascade not null,
  routine_name text,
  workout_date date default current_date,
  duration_minutes integer,
  notes text,
  created_at timestamp with time zone default now()
);

alter table workouts enable row level security;

create policy "Users can manage own workouts" on workouts
  for all using (auth.uid() = user_id);

create table exercises (
  id uuid default uuid_generate_v4() primary key,
  workout_id uuid references workouts(id) on delete cascade not null,
  exercise_name text not null,
  sets integer,
  repetitions integer,
  weight numeric,
  created_at timestamp with time zone default now()
);

alter table exercises enable row level security;

create policy "Users can manage own exercises" on exercises
  for all using (
    exists (select 1 from workouts where id = workout_id and user_id = auth.uid())
  );

-- ============================================
-- NUTRITION
-- ============================================
create table meals (
  id uuid default uuid_generate_v4() primary key,
  user_id uuid references auth.users on delete cascade not null,
  meal_time text,
  calories integer,
  protein numeric,
  carbs numeric,
  fat numeric,
  water_ml integer,
  recipe_url text,
  shopping_list text[],
  meal_date date default current_date,
  created_at timestamp with time zone default now()
);

alter table meals enable row level security;

create policy "Users can manage own meals" on meals
  for all using (auth.uid() = user_id);

-- ============================================
-- MENTAL WELLNESS
-- ============================================
create table journals (
  id uuid default uuid_generate_v4() primary key,
  user_id uuid references auth.users on delete cascade not null,
  journal_type text,
  content text,
  mood text,
  energy integer check (energy between 1 and 10),
  focus integer check (focus between 1 and 10),
  productivity integer check (productivity between 1 and 10),
  sleep_quality integer check (sleep_quality between 1 and 10),
  created_at timestamp with time zone default now(),
  updated_at timestamp with time zone default now()
);

alter table journals enable row level security;

create policy "Users can manage own journals" on journals
  for all using (auth.uid() = user_id);

-- ============================================
-- CALENDAR EVENTS
-- ============================================
create type event_category as enum ('task', 'deadline', 'milestone', 'study', 'workout', 'appointment', 'social', 'habit', 'scholarship', 'job_application', 'travel');

create table calendar_events (
  id uuid default uuid_generate_v4() primary key,
  user_id uuid references auth.users on delete cascade not null,
  title text not null,
  category event_category,
  start_datetime timestamp with time zone not null,
  end_datetime timestamp with time zone not null,
  recurrence_rule text,
  location text,
  notes text,
  color text,
  created_at timestamp with time zone default now(),
  updated_at timestamp with time zone default now()
);

alter table calendar_events enable row level security;

create policy "Users can manage own calendar events" on calendar_events
  for all using (auth.uid() = user_id);

-- ============================================
-- AI PERMISSIONS & CONVERSATIONS
-- ============================================
create table ai_permissions (
  id uuid references auth.users on delete cascade primary key,
  section text not null,
  can_read boolean default false,
  can_write boolean default false,
  created_at timestamp with time zone default now()
);

alter table ai_permissions enable row level security;

create policy "Users can manage own AI permissions" on ai_permissions
  for all using (auth.uid() = id);

create table ai_conversations (
  id uuid default uuid_generate_v4() primary key,
  user_id uuid references auth.users on delete cascade not null,
  role text,
  content text,
  section text,
  created_at timestamp with time zone default now()
);

alter table ai_conversations enable row level security;

create policy "Users can manage own AI conversations" on ai_conversations
  for all using (auth.uid() = user_id);

-- ============================================
-- AUDIT LOGS
-- ============================================
create table audit_logs (
  id uuid default uuid_generate_v4() primary key,
  user_id uuid references auth.users on delete cascade,
  action text,
  entity_type text,
  entity_id uuid,
  details jsonb,
  created_at timestamp with time zone default now()
);

alter table audit_logs enable row level security;

create policy "Users can view own audit logs" on audit_logs
  for select using (auth.uid() = user_id);

-- ============================================
-- BACKUP METADATA
-- ============================================
create table backup_metadata (
  id uuid default uuid_generate_v4() primary key,
  user_id uuid references auth.users on delete cascade not null,
  backup_type text,
  file_path text,
  backup_date timestamp with time zone default now(),
  size_bytes bigint,
  checksum text
);

alter table backup_metadata enable row level security;

create policy "Users can manage own backup metadata" on backup_metadata
  for all using (auth.uid() = user_id);

-- ============================================
-- UPDATED_AT TRIGGERS
-- ============================================
create or replace function update_updated_at_column()
returns trigger as $$
begin
  new.updated_at = now();
  return new;
end;
$$ language 'plpgsql';

create trigger update_profiles_updated_at before update on profiles
  for each row execute procedure update_updated_at_column();

create trigger update_settings_updated_at before update on settings
  for each row execute procedure update_updated_at_column();

create trigger update_goals_updated_at before update on goals
  for each row execute procedure update_updated_at_column();

create trigger update_milestones_updated_at before update on milestones
  for each row execute procedure update_updated_at_column();

create trigger update_tasks_updated_at before update on tasks
  for each row execute procedure update_updated_at_column();

create trigger update_habits_updated_at before update on habits
  for each row execute procedure update_updated_at_column();

create trigger update_projects_updated_at before update on projects
  for each row execute procedure update_updated_at_column();

create trigger update_opportunities_updated_at before update on opportunities
  for each row execute procedure update_updated_at_column();

create trigger update_journals_updated_at before update on journals
  for each row execute procedure update_updated_at_column();

create trigger update_calendar_events_updated_at before update on calendar_events
  for each row execute procedure update_updated_at_column();