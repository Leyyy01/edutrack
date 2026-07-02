-- =====================================================
-- EduTrack Database Schema v1.0
-- =====================================================

create extension if not exists "pgcrypto";

---------------------------------------------------------
-- PROFILES
---------------------------------------------------------

create table profiles (
    id uuid primary key references auth.users(id) on delete cascade,

    role text not null check (
        role in ('admin','teacher','student')
    ),

    first_name text not null,
    middle_name text,
    last_name text not null,

    photo_url text,

    created_at timestamptz default now(),
    updated_at timestamptz default now()
);

---------------------------------------------------------
-- SECTIONS
---------------------------------------------------------

create table sections (
    id uuid primary key default gen_random_uuid(),

    name text not null,

    grade_level integer not null,

    school_year text not null,

    created_at timestamptz default now()
);

---------------------------------------------------------
-- STUDENTS
---------------------------------------------------------

create table students (
    id uuid primary key default gen_random_uuid(),

    profile_id uuid unique
        references profiles(id)
        on delete cascade,

    student_number text unique not null,

    section_id uuid
        references sections(id),

    status text default 'active'
);