--
-- PostgreSQL database dump
--

\restrict yLCgRYCbcCYS8mri3cpYbkcXd2tOxxBvh7qmsOo11zjLvTchS2gcYgsJpIax4Jt

-- Dumped from database version 18.6
-- Dumped by pg_dump version 18.6

SET statement_timeout = 0;
SET lock_timeout = 0;
SET idle_in_transaction_session_timeout = 0;
SET transaction_timeout = 0;
SET client_encoding = 'UTF8';
SET standard_conforming_strings = on;
SELECT pg_catalog.set_config('search_path', '', false);
SET check_function_bodies = false;
SET xmloption = content;
SET client_min_messages = warning;
SET row_security = off;

ALTER TABLE IF EXISTS ONLY public."_ConversationParticipants" DROP CONSTRAINT IF EXISTS "_ConversationParticipants_B_fkey";
ALTER TABLE IF EXISTS ONLY public."_ConversationParticipants" DROP CONSTRAINT IF EXISTS "_ConversationParticipants_A_fkey";
ALTER TABLE IF EXISTS ONLY public."Shortlist" DROP CONSTRAINT IF EXISTS "Shortlist_userId_fkey";
ALTER TABLE IF EXISTS ONLY public."Shortlist" DROP CONSTRAINT IF EXISTS "Shortlist_collegeId_fkey";
ALTER TABLE IF EXISTS ONLY public."Scholarship" DROP CONSTRAINT IF EXISTS "Scholarship_countryId_fkey";
ALTER TABLE IF EXISTS ONLY public."Review" DROP CONSTRAINT IF EXISTS "Review_reviewerId_fkey";
ALTER TABLE IF EXISTS ONLY public."Review" DROP CONSTRAINT IF EXISTS "Review_collegeProfileId_fkey";
ALTER TABLE IF EXISTS ONLY public."Review" DROP CONSTRAINT IF EXISTS "Review_collegeId_fkey";
ALTER TABLE IF EXISTS ONLY public."RecentlyViewed" DROP CONSTRAINT IF EXISTS "RecentlyViewed_userId_fkey";
ALTER TABLE IF EXISTS ONLY public."RecentlyViewed" DROP CONSTRAINT IF EXISTS "RecentlyViewed_collegeId_fkey";
ALTER TABLE IF EXISTS ONLY public."Notification" DROP CONSTRAINT IF EXISTS "Notification_userId_fkey";
ALTER TABLE IF EXISTS ONLY public."Message" DROP CONSTRAINT IF EXISTS "Message_senderId_fkey";
ALTER TABLE IF EXISTS ONLY public."Message" DROP CONSTRAINT IF EXISTS "Message_receiverId_fkey";
ALTER TABLE IF EXISTS ONLY public."Message" DROP CONSTRAINT IF EXISTS "Message_conversationId_fkey";
ALTER TABLE IF EXISTS ONLY public."EntranceExam" DROP CONSTRAINT IF EXISTS "EntranceExam_countryId_fkey";
ALTER TABLE IF EXISTS ONLY public."Course" DROP CONSTRAINT IF EXISTS "Course_collegeId_fkey";
ALTER TABLE IF EXISTS ONLY public."CounsellingSession" DROP CONSTRAINT IF EXISTS "CounsellingSession_studentId_fkey";
ALTER TABLE IF EXISTS ONLY public."CounsellingSession" DROP CONSTRAINT IF EXISTS "CounsellingSession_collegeId_fkey";
ALTER TABLE IF EXISTS ONLY public."Conversation" DROP CONSTRAINT IF EXISTS "Conversation_collegeId_fkey";
ALTER TABLE IF EXISTS ONLY public."College" DROP CONSTRAINT IF EXISTS "College_ownerId_fkey";
ALTER TABLE IF EXISTS ONLY public."College" DROP CONSTRAINT IF EXISTS "College_countryId_fkey";
ALTER TABLE IF EXISTS ONLY public."College" DROP CONSTRAINT IF EXISTS "College_cityId_fkey";
ALTER TABLE IF EXISTS ONLY public."CollegeReport" DROP CONSTRAINT IF EXISTS "CollegeReport_reporterId_fkey";
ALTER TABLE IF EXISTS ONLY public."CollegeReport" DROP CONSTRAINT IF EXISTS "CollegeReport_collegeId_fkey";
ALTER TABLE IF EXISTS ONLY public."CollegeProfile" DROP CONSTRAINT IF EXISTS "CollegeProfile_userId_fkey";
ALTER TABLE IF EXISTS ONLY public."CollegeImage" DROP CONSTRAINT IF EXISTS "CollegeImage_collegeId_fkey";
ALTER TABLE IF EXISTS ONLY public."CollegeFacility" DROP CONSTRAINT IF EXISTS "CollegeFacility_collegeId_fkey";
ALTER TABLE IF EXISTS ONLY public."CollegeEnquiry" DROP CONSTRAINT IF EXISTS "CollegeEnquiry_studentId_fkey";
ALTER TABLE IF EXISTS ONLY public."CollegeEnquiry" DROP CONSTRAINT IF EXISTS "CollegeEnquiry_collegeId_fkey";
ALTER TABLE IF EXISTS ONLY public."City" DROP CONSTRAINT IF EXISTS "City_countryId_fkey";
ALTER TABLE IF EXISTS ONLY public."Application" DROP CONSTRAINT IF EXISTS "Application_studentId_fkey";
ALTER TABLE IF EXISTS ONLY public."Application" DROP CONSTRAINT IF EXISTS "Application_courseId_fkey";
ALTER TABLE IF EXISTS ONLY public."Application" DROP CONSTRAINT IF EXISTS "Application_collegeId_fkey";
ALTER TABLE IF EXISTS ONLY public."Accreditation" DROP CONSTRAINT IF EXISTS "Accreditation_collegeId_fkey";
DROP INDEX IF EXISTS public."_ConversationParticipants_B_index";
DROP INDEX IF EXISTS public."User_role_idx";
DROP INDEX IF EXISTS public."User_isDummy_idx";
DROP INDEX IF EXISTS public."User_email_key";
DROP INDEX IF EXISTS public."User_email_idx";
DROP INDEX IF EXISTS public."User_customId_key";
DROP INDEX IF EXISTS public."SystemSetting_key_key";
DROP INDEX IF EXISTS public."SystemSetting_key_idx";
DROP INDEX IF EXISTS public."Shortlist_userId_idx";
DROP INDEX IF EXISTS public."Shortlist_userId_collegeId_key";
DROP INDEX IF EXISTS public."Shortlist_collegeId_idx";
DROP INDEX IF EXISTS public."Scholarship_stream_idx";
DROP INDEX IF EXISTS public."Scholarship_isFeatured_idx";
DROP INDEX IF EXISTS public."Scholarship_isDummy_idx";
DROP INDEX IF EXISTS public."Scholarship_degree_idx";
DROP INDEX IF EXISTS public."Scholarship_countryId_idx";
DROP INDEX IF EXISTS public."Review_reviewerId_idx";
DROP INDEX IF EXISTS public."Review_reviewerId_collegeId_key";
DROP INDEX IF EXISTS public."Review_collegeId_idx";
DROP INDEX IF EXISTS public."RecentlyViewed_viewedAt_idx";
DROP INDEX IF EXISTS public."RecentlyViewed_userId_idx";
DROP INDEX IF EXISTS public."RecentlyViewed_userId_collegeId_key";
DROP INDEX IF EXISTS public."RecentlyViewed_collegeId_idx";
DROP INDEX IF EXISTS public."Notification_userId_idx";
DROP INDEX IF EXISTS public."Notification_isRead_idx";
DROP INDEX IF EXISTS public."Notification_createdAt_idx";
DROP INDEX IF EXISTS public."Message_senderId_idx";
DROP INDEX IF EXISTS public."Message_receiverId_idx";
DROP INDEX IF EXISTS public."Message_isRead_idx";
DROP INDEX IF EXISTS public."Message_createdAt_idx";
DROP INDEX IF EXISTS public."Message_conversationId_idx";
DROP INDEX IF EXISTS public."EntranceExam_stream_idx";
DROP INDEX IF EXISTS public."EntranceExam_name_key";
DROP INDEX IF EXISTS public."EntranceExam_isFeatured_idx";
DROP INDEX IF EXISTS public."EntranceExam_isDummy_idx";
DROP INDEX IF EXISTS public."EntranceExam_countryId_idx";
DROP INDEX IF EXISTS public."Course_stream_idx";
DROP INDEX IF EXISTS public."Course_mode_idx";
DROP INDEX IF EXISTS public."Course_isDummy_idx";
DROP INDEX IF EXISTS public."Course_isActive_idx";
DROP INDEX IF EXISTS public."Course_degree_idx";
DROP INDEX IF EXISTS public."Course_collegeId_idx";
DROP INDEX IF EXISTS public."Country_name_key";
DROP INDEX IF EXISTS public."Country_code_key";
DROP INDEX IF EXISTS public."Country_code_idx";
DROP INDEX IF EXISTS public."CounsellingSession_studentId_idx";
DROP INDEX IF EXISTS public."CounsellingSession_status_idx";
DROP INDEX IF EXISTS public."CounsellingSession_date_idx";
DROP INDEX IF EXISTS public."CounsellingSession_createdAt_idx";
DROP INDEX IF EXISTS public."CounsellingSession_collegeId_idx";
DROP INDEX IF EXISTS public."Conversation_updatedAt_idx";
DROP INDEX IF EXISTS public."Conversation_collegeId_idx";
DROP INDEX IF EXISTS public."College_status_idx";
DROP INDEX IF EXISTS public."College_slug_key";
DROP INDEX IF EXISTS public."College_ownerId_idx";
DROP INDEX IF EXISTS public."College_nirfRanking_idx";
DROP INDEX IF EXISTS public."College_isVerified_idx";
DROP INDEX IF EXISTS public."College_isFeatured_idx";
DROP INDEX IF EXISTS public."College_isDummy_idx";
DROP INDEX IF EXISTS public."College_createdAt_idx";
DROP INDEX IF EXISTS public."College_countryId_idx";
DROP INDEX IF EXISTS public."College_collegeType_idx";
DROP INDEX IF EXISTS public."College_cityId_idx";
DROP INDEX IF EXISTS public."CollegeReport_reporterId_idx";
DROP INDEX IF EXISTS public."CollegeReport_isDummy_idx";
DROP INDEX IF EXISTS public."CollegeReport_createdAt_idx";
DROP INDEX IF EXISTS public."CollegeReport_collegeId_idx";
DROP INDEX IF EXISTS public."CollegeProfile_userId_key";
DROP INDEX IF EXISTS public."CollegeImage_isPrimary_idx";
DROP INDEX IF EXISTS public."CollegeImage_collegeId_idx";
DROP INDEX IF EXISTS public."CollegeFacility_collegeId_idx";
DROP INDEX IF EXISTS public."CollegeEnquiry_studentId_idx";
DROP INDEX IF EXISTS public."CollegeEnquiry_status_idx";
DROP INDEX IF EXISTS public."CollegeEnquiry_isDummy_idx";
DROP INDEX IF EXISTS public."CollegeEnquiry_createdAt_idx";
DROP INDEX IF EXISTS public."CollegeEnquiry_collegeId_idx";
DROP INDEX IF EXISTS public."City_name_countryId_key";
DROP INDEX IF EXISTS public."City_countryId_idx";
DROP INDEX IF EXISTS public."Application_studentId_idx";
DROP INDEX IF EXISTS public."Application_status_idx";
DROP INDEX IF EXISTS public."Application_isDummy_idx";
DROP INDEX IF EXISTS public."Application_createdAt_idx";
DROP INDEX IF EXISTS public."Application_courseId_idx";
DROP INDEX IF EXISTS public."Application_collegeId_idx";
DROP INDEX IF EXISTS public."Advertisement_placement_idx";
DROP INDEX IF EXISTS public."Advertisement_isExclusive_idx";
DROP INDEX IF EXISTS public."Advertisement_isDummy_idx";
DROP INDEX IF EXISTS public."Advertisement_isActive_idx";
DROP INDEX IF EXISTS public."Advertisement_displayOrder_idx";
DROP INDEX IF EXISTS public."Accreditation_collegeId_idx";
ALTER TABLE IF EXISTS ONLY public."_ConversationParticipants" DROP CONSTRAINT IF EXISTS "_ConversationParticipants_AB_pkey";
ALTER TABLE IF EXISTS ONLY public."User" DROP CONSTRAINT IF EXISTS "User_pkey";
ALTER TABLE IF EXISTS ONLY public."SystemSetting" DROP CONSTRAINT IF EXISTS "SystemSetting_pkey";
ALTER TABLE IF EXISTS ONLY public."Shortlist" DROP CONSTRAINT IF EXISTS "Shortlist_pkey";
ALTER TABLE IF EXISTS ONLY public."Scholarship" DROP CONSTRAINT IF EXISTS "Scholarship_pkey";
ALTER TABLE IF EXISTS ONLY public."Review" DROP CONSTRAINT IF EXISTS "Review_pkey";
ALTER TABLE IF EXISTS ONLY public."RecentlyViewed" DROP CONSTRAINT IF EXISTS "RecentlyViewed_pkey";
ALTER TABLE IF EXISTS ONLY public."Notification" DROP CONSTRAINT IF EXISTS "Notification_pkey";
ALTER TABLE IF EXISTS ONLY public."Message" DROP CONSTRAINT IF EXISTS "Message_pkey";
ALTER TABLE IF EXISTS ONLY public."EntranceExam" DROP CONSTRAINT IF EXISTS "EntranceExam_pkey";
ALTER TABLE IF EXISTS ONLY public."Course" DROP CONSTRAINT IF EXISTS "Course_pkey";
ALTER TABLE IF EXISTS ONLY public."Country" DROP CONSTRAINT IF EXISTS "Country_pkey";
ALTER TABLE IF EXISTS ONLY public."CounsellingSession" DROP CONSTRAINT IF EXISTS "CounsellingSession_pkey";
ALTER TABLE IF EXISTS ONLY public."Conversation" DROP CONSTRAINT IF EXISTS "Conversation_pkey";
ALTER TABLE IF EXISTS ONLY public."College" DROP CONSTRAINT IF EXISTS "College_pkey";
ALTER TABLE IF EXISTS ONLY public."CollegeReport" DROP CONSTRAINT IF EXISTS "CollegeReport_pkey";
ALTER TABLE IF EXISTS ONLY public."CollegeProfile" DROP CONSTRAINT IF EXISTS "CollegeProfile_pkey";
ALTER TABLE IF EXISTS ONLY public."CollegeImage" DROP CONSTRAINT IF EXISTS "CollegeImage_pkey";
ALTER TABLE IF EXISTS ONLY public."CollegeFacility" DROP CONSTRAINT IF EXISTS "CollegeFacility_pkey";
ALTER TABLE IF EXISTS ONLY public."CollegeEnquiry" DROP CONSTRAINT IF EXISTS "CollegeEnquiry_pkey";
ALTER TABLE IF EXISTS ONLY public."City" DROP CONSTRAINT IF EXISTS "City_pkey";
ALTER TABLE IF EXISTS ONLY public."Application" DROP CONSTRAINT IF EXISTS "Application_pkey";
ALTER TABLE IF EXISTS ONLY public."Advertisement" DROP CONSTRAINT IF EXISTS "Advertisement_pkey";
ALTER TABLE IF EXISTS ONLY public."Accreditation" DROP CONSTRAINT IF EXISTS "Accreditation_pkey";
DROP TABLE IF EXISTS public."_ConversationParticipants";
DROP TABLE IF EXISTS public."User";
DROP TABLE IF EXISTS public."SystemSetting";
DROP TABLE IF EXISTS public."Shortlist";
DROP TABLE IF EXISTS public."Scholarship";
DROP TABLE IF EXISTS public."Review";
DROP TABLE IF EXISTS public."RecentlyViewed";
DROP TABLE IF EXISTS public."Notification";
DROP TABLE IF EXISTS public."Message";
DROP TABLE IF EXISTS public."EntranceExam";
DROP TABLE IF EXISTS public."Course";
DROP TABLE IF EXISTS public."Country";
DROP TABLE IF EXISTS public."CounsellingSession";
DROP TABLE IF EXISTS public."Conversation";
DROP TABLE IF EXISTS public."CollegeReport";
DROP TABLE IF EXISTS public."CollegeProfile";
DROP TABLE IF EXISTS public."CollegeImage";
DROP TABLE IF EXISTS public."CollegeFacility";
DROP TABLE IF EXISTS public."CollegeEnquiry";
DROP TABLE IF EXISTS public."College";
DROP TABLE IF EXISTS public."City";
DROP TABLE IF EXISTS public."Application";
DROP TABLE IF EXISTS public."Advertisement";
DROP TABLE IF EXISTS public."Accreditation";
DROP TYPE IF EXISTS public."StudyMode";
DROP TYPE IF EXISTS public."Stream";
DROP TYPE IF EXISTS public."SessionType";
DROP TYPE IF EXISTS public."SessionStatus";
DROP TYPE IF EXISTS public."Role";
DROP TYPE IF EXISTS public."ReportReason";
DROP TYPE IF EXISTS public."NotificationType";
DROP TYPE IF EXISTS public."ImageCategory";
DROP TYPE IF EXISTS public."EnquiryStatus";
DROP TYPE IF EXISTS public."DegreeType";
DROP TYPE IF EXISTS public."CollegeType";
DROP TYPE IF EXISTS public."CollegeStatus";
DROP TYPE IF EXISTS public."CollegeGender";
DROP TYPE IF EXISTS public."ApplicationStatus";
DROP TYPE IF EXISTS public."AdPlacement";
DROP TYPE IF EXISTS public."AdFormat";
DROP TYPE IF EXISTS public."AccreditationType";
--
-- Name: AccreditationType; Type: TYPE; Schema: public; Owner: postgres
--

CREATE TYPE public."AccreditationType" AS ENUM (
    'NAAC',
    'NBA',
    'NIRF',
    'QS',
    'TIMES',
    'ARWU',
    'OTHER'
);


ALTER TYPE public."AccreditationType" OWNER TO postgres;

--
-- Name: AdFormat; Type: TYPE; Schema: public; Owner: postgres
--

CREATE TYPE public."AdFormat" AS ENUM (
    'FULL_WIDTH',
    'HALF_WIDTH',
    'QUAD_GRID'
);


ALTER TYPE public."AdFormat" OWNER TO postgres;

--
-- Name: AdPlacement; Type: TYPE; Schema: public; Owner: postgres
--

CREATE TYPE public."AdPlacement" AS ENUM (
    'HOME_ONLY',
    'INNER_ONLY',
    'BOTH',
    'COLLEGES_ONLY',
    'COLLEGE_DETAIL_ONLY',
    'SCHOLARSHIPS_ONLY',
    'EXAMS_ONLY'
);


ALTER TYPE public."AdPlacement" OWNER TO postgres;

--
-- Name: ApplicationStatus; Type: TYPE; Schema: public; Owner: postgres
--

CREATE TYPE public."ApplicationStatus" AS ENUM (
    'NEW',
    'REVIEWED',
    'SHORTLISTED',
    'REJECTED',
    'ENROLLED'
);


ALTER TYPE public."ApplicationStatus" OWNER TO postgres;

--
-- Name: CollegeGender; Type: TYPE; Schema: public; Owner: postgres
--

CREATE TYPE public."CollegeGender" AS ENUM (
    'CO_ED',
    'BOYS_ONLY',
    'GIRLS_ONLY'
);


ALTER TYPE public."CollegeGender" OWNER TO postgres;

--
-- Name: CollegeStatus; Type: TYPE; Schema: public; Owner: postgres
--

CREATE TYPE public."CollegeStatus" AS ENUM (
    'DRAFT',
    'PENDING_VERIFICATION',
    'ACTIVE',
    'REJECTED',
    'ARCHIVED'
);


ALTER TYPE public."CollegeStatus" OWNER TO postgres;

--
-- Name: CollegeType; Type: TYPE; Schema: public; Owner: postgres
--

CREATE TYPE public."CollegeType" AS ENUM (
    'GOVERNMENT',
    'PRIVATE',
    'DEEMED',
    'AUTONOMOUS',
    'CENTRAL',
    'INTERNATIONAL'
);


ALTER TYPE public."CollegeType" OWNER TO postgres;

--
-- Name: DegreeType; Type: TYPE; Schema: public; Owner: postgres
--

CREATE TYPE public."DegreeType" AS ENUM (
    'BACHELOR',
    'MASTER',
    'DIPLOMA',
    'PHD',
    'CERTIFICATE',
    'INTEGRATED',
    'ASSOCIATE'
);


ALTER TYPE public."DegreeType" OWNER TO postgres;

--
-- Name: EnquiryStatus; Type: TYPE; Schema: public; Owner: postgres
--

CREATE TYPE public."EnquiryStatus" AS ENUM (
    'NEW',
    'CONTACTED',
    'RESPONDED',
    'CLOSED',
    'SPAM'
);


ALTER TYPE public."EnquiryStatus" OWNER TO postgres;

--
-- Name: ImageCategory; Type: TYPE; Schema: public; Owner: postgres
--

CREATE TYPE public."ImageCategory" AS ENUM (
    'EXTERIOR',
    'CAMPUS',
    'CLASSROOM',
    'HOSTEL',
    'LIBRARY',
    'SPORTS',
    'LAB',
    'AUDITORIUM',
    'OTHER'
);


ALTER TYPE public."ImageCategory" OWNER TO postgres;

--
-- Name: NotificationType; Type: TYPE; Schema: public; Owner: postgres
--

CREATE TYPE public."NotificationType" AS ENUM (
    'APPLICATION_RECEIVED',
    'APPLICATION_REVIEWED',
    'ENQUIRY_RECEIVED',
    'SESSION_BOOKED',
    'SESSION_CONFIRMED',
    'SESSION_REJECTED',
    'COLLEGE_APPROVED',
    'COLLEGE_REJECTED',
    'MESSAGE_RECEIVED',
    'ADMIN_ALERT'
);


ALTER TYPE public."NotificationType" OWNER TO postgres;

--
-- Name: ReportReason; Type: TYPE; Schema: public; Owner: postgres
--

CREATE TYPE public."ReportReason" AS ENUM (
    'FAKE_COLLEGE',
    'INCORRECT_INFORMATION',
    'DUPLICATE_LISTING',
    'SPAM',
    'INAPPROPRIATE_CONTENT',
    'OTHER'
);


ALTER TYPE public."ReportReason" OWNER TO postgres;

--
-- Name: Role; Type: TYPE; Schema: public; Owner: postgres
--

CREATE TYPE public."Role" AS ENUM (
    'USER',
    'COLLEGE_ADMIN',
    'AGENT',
    'ADMIN'
);


ALTER TYPE public."Role" OWNER TO postgres;

--
-- Name: SessionStatus; Type: TYPE; Schema: public; Owner: postgres
--

CREATE TYPE public."SessionStatus" AS ENUM (
    'PENDING',
    'CONFIRMED',
    'COMPLETED',
    'CANCELLED'
);


ALTER TYPE public."SessionStatus" OWNER TO postgres;

--
-- Name: SessionType; Type: TYPE; Schema: public; Owner: postgres
--

CREATE TYPE public."SessionType" AS ENUM (
    'IN_PERSON',
    'VIDEO_CALL'
);


ALTER TYPE public."SessionType" OWNER TO postgres;

--
-- Name: Stream; Type: TYPE; Schema: public; Owner: postgres
--

CREATE TYPE public."Stream" AS ENUM (
    'ENGINEERING',
    'MEDICAL',
    'ARTS',
    'COMMERCE',
    'SCIENCE',
    'LAW',
    'MANAGEMENT',
    'DESIGN',
    'PHARMACY',
    'AGRICULTURE',
    'EDUCATION',
    'HOTEL_MANAGEMENT',
    'ARCHITECTURE',
    'NURSING',
    'SOCIAL_SCIENCE',
    'MEDIA',
    'INFORMATION_TECHNOLOGY',
    'OTHER'
);


ALTER TYPE public."Stream" OWNER TO postgres;

--
-- Name: StudyMode; Type: TYPE; Schema: public; Owner: postgres
--

CREATE TYPE public."StudyMode" AS ENUM (
    'FULL_TIME',
    'PART_TIME',
    'ONLINE',
    'DISTANCE',
    'HYBRID'
);


ALTER TYPE public."StudyMode" OWNER TO postgres;

SET default_tablespace = '';

SET default_table_access_method = heap;

--
-- Name: Accreditation; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public."Accreditation" (
    id text NOT NULL,
    "collegeId" text NOT NULL,
    type public."AccreditationType" NOT NULL,
    grade text,
    year integer,
    "validUntil" timestamp(3) without time zone
);


ALTER TABLE public."Accreditation" OWNER TO postgres;

--
-- Name: Advertisement; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public."Advertisement" (
    id text NOT NULL,
    name text NOT NULL,
    "imageUrl" text NOT NULL,
    "targetUrl" text NOT NULL,
    placement public."AdPlacement" DEFAULT 'BOTH'::public."AdPlacement" NOT NULL,
    format public."AdFormat" DEFAULT 'FULL_WIDTH'::public."AdFormat" NOT NULL,
    "isExclusive" boolean DEFAULT false NOT NULL,
    "isActive" boolean DEFAULT true NOT NULL,
    "displayOrder" integer DEFAULT 0 NOT NULL,
    "clickCount" integer DEFAULT 0 NOT NULL,
    "createdAt" timestamp(3) without time zone DEFAULT CURRENT_TIMESTAMP NOT NULL,
    "updatedAt" timestamp(3) without time zone NOT NULL,
    "isDummy" boolean DEFAULT false NOT NULL
);


ALTER TABLE public."Advertisement" OWNER TO postgres;

--
-- Name: Application; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public."Application" (
    id text NOT NULL,
    "studentId" text NOT NULL,
    "collegeId" text NOT NULL,
    "courseId" text,
    name text NOT NULL,
    email text NOT NULL,
    phone text,
    message text,
    documents text[],
    status public."ApplicationStatus" DEFAULT 'NEW'::public."ApplicationStatus" NOT NULL,
    "createdAt" timestamp(3) without time zone DEFAULT CURRENT_TIMESTAMP NOT NULL,
    "updatedAt" timestamp(3) without time zone NOT NULL,
    "isDummy" boolean DEFAULT false NOT NULL
);


ALTER TABLE public."Application" OWNER TO postgres;

--
-- Name: City; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public."City" (
    id text NOT NULL,
    name text NOT NULL,
    slug text NOT NULL,
    "countryId" text NOT NULL,
    "createdAt" timestamp(3) without time zone DEFAULT CURRENT_TIMESTAMP NOT NULL
);


ALTER TABLE public."City" OWNER TO postgres;

--
-- Name: College; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public."College" (
    id text NOT NULL,
    name text NOT NULL,
    slug text NOT NULL,
    description text NOT NULL,
    "collegeType" public."CollegeType" DEFAULT 'PRIVATE'::public."CollegeType" NOT NULL,
    "countryId" text NOT NULL,
    "cityId" text NOT NULL,
    state text,
    address text NOT NULL,
    pincode text,
    latitude double precision,
    longitude double precision,
    website text,
    phone text,
    email text,
    "establishedYear" integer,
    "totalStudents" integer,
    "campusArea" text,
    gender public."CollegeGender" DEFAULT 'CO_ED'::public."CollegeGender" NOT NULL,
    affiliation text,
    "nirfRanking" integer,
    "qsRanking" integer,
    "timesRanking" integer,
    "isVerified" boolean DEFAULT false NOT NULL,
    "isFeatured" boolean DEFAULT false NOT NULL,
    status public."CollegeStatus" DEFAULT 'DRAFT'::public."CollegeStatus" NOT NULL,
    "rejectionReason" text,
    "viewCount" integer DEFAULT 0 NOT NULL,
    "ownerId" text NOT NULL,
    "createdAt" timestamp(3) without time zone DEFAULT CURRENT_TIMESTAMP NOT NULL,
    "updatedAt" timestamp(3) without time zone NOT NULL,
    "entranceExamDetails" text,
    "hasEntranceExam" boolean DEFAULT false NOT NULL,
    "hasScholarship" boolean DEFAULT false NOT NULL,
    "scholarshipDetails" text,
    "isDummy" boolean DEFAULT false NOT NULL
);


ALTER TABLE public."College" OWNER TO postgres;

--
-- Name: CollegeEnquiry; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public."CollegeEnquiry" (
    id text NOT NULL,
    "studentId" text NOT NULL,
    "collegeId" text NOT NULL,
    "courseId" text,
    name text NOT NULL,
    email text NOT NULL,
    phone text,
    message text NOT NULL,
    status public."EnquiryStatus" DEFAULT 'NEW'::public."EnquiryStatus" NOT NULL,
    "createdAt" timestamp(3) without time zone DEFAULT CURRENT_TIMESTAMP NOT NULL,
    "updatedAt" timestamp(3) without time zone NOT NULL,
    "isDummy" boolean DEFAULT false NOT NULL
);


ALTER TABLE public."CollegeEnquiry" OWNER TO postgres;

--
-- Name: CollegeFacility; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public."CollegeFacility" (
    id text NOT NULL,
    "collegeId" text NOT NULL,
    name text NOT NULL,
    icon text
);


ALTER TABLE public."CollegeFacility" OWNER TO postgres;

--
-- Name: CollegeImage; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public."CollegeImage" (
    id text NOT NULL,
    "collegeId" text NOT NULL,
    url text NOT NULL,
    "publicId" text,
    "altText" text,
    category public."ImageCategory" DEFAULT 'EXTERIOR'::public."ImageCategory" NOT NULL,
    "isPrimary" boolean DEFAULT false NOT NULL,
    "sortOrder" integer DEFAULT 0 NOT NULL,
    "createdAt" timestamp(3) without time zone DEFAULT CURRENT_TIMESTAMP NOT NULL
);


ALTER TABLE public."CollegeImage" OWNER TO postgres;

--
-- Name: CollegeProfile; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public."CollegeProfile" (
    id text NOT NULL,
    "userId" text NOT NULL,
    "organizationName" text,
    designation text,
    bio text,
    "ratingAverage" double precision DEFAULT 0.0 NOT NULL,
    "isFeatured" boolean DEFAULT true NOT NULL,
    "createdAt" timestamp(3) without time zone DEFAULT CURRENT_TIMESTAMP NOT NULL,
    "updatedAt" timestamp(3) without time zone NOT NULL
);


ALTER TABLE public."CollegeProfile" OWNER TO postgres;

--
-- Name: CollegeReport; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public."CollegeReport" (
    id text NOT NULL,
    "collegeId" text NOT NULL,
    "reporterId" text NOT NULL,
    reason public."ReportReason" NOT NULL,
    details text NOT NULL,
    "createdAt" timestamp(3) without time zone DEFAULT CURRENT_TIMESTAMP NOT NULL,
    "isDummy" boolean DEFAULT false NOT NULL
);


ALTER TABLE public."CollegeReport" OWNER TO postgres;

--
-- Name: Conversation; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public."Conversation" (
    id text NOT NULL,
    "collegeId" text,
    "createdAt" timestamp(3) without time zone DEFAULT CURRENT_TIMESTAMP NOT NULL,
    "updatedAt" timestamp(3) without time zone NOT NULL
);


ALTER TABLE public."Conversation" OWNER TO postgres;

--
-- Name: CounsellingSession; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public."CounsellingSession" (
    id text NOT NULL,
    "studentId" text NOT NULL,
    "collegeId" text NOT NULL,
    date timestamp(3) without time zone NOT NULL,
    "timeSlot" text NOT NULL,
    type public."SessionType" DEFAULT 'VIDEO_CALL'::public."SessionType" NOT NULL,
    status public."SessionStatus" DEFAULT 'PENDING'::public."SessionStatus" NOT NULL,
    notes text,
    "meetingLink" text,
    "createdAt" timestamp(3) without time zone DEFAULT CURRENT_TIMESTAMP NOT NULL,
    "updatedAt" timestamp(3) without time zone NOT NULL
);


ALTER TABLE public."CounsellingSession" OWNER TO postgres;

--
-- Name: Country; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public."Country" (
    id text NOT NULL,
    name text NOT NULL,
    code text NOT NULL,
    flag text,
    "createdAt" timestamp(3) without time zone DEFAULT CURRENT_TIMESTAMP NOT NULL
);


ALTER TABLE public."Country" OWNER TO postgres;

--
-- Name: Course; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public."Course" (
    id text NOT NULL,
    "collegeId" text NOT NULL,
    name text NOT NULL,
    degree public."DegreeType" NOT NULL,
    stream public."Stream" NOT NULL,
    "durationYears" double precision NOT NULL,
    "totalSeats" integer,
    "annualFees" numeric(15,2) NOT NULL,
    "feeCurrency" text DEFAULT 'INR'::text NOT NULL,
    mode public."StudyMode" DEFAULT 'FULL_TIME'::public."StudyMode" NOT NULL,
    eligibility text NOT NULL,
    "entranceExams" text[],
    "languageRequirement" text,
    "placementRate" double precision,
    "avgSalary" numeric(15,2),
    "highestSalary" numeric(15,2),
    "salaryCurrency" text DEFAULT 'INR'::text,
    "scholarshipAvailable" boolean DEFAULT false NOT NULL,
    "applicationDeadline" timestamp(3) without time zone,
    "startDate" timestamp(3) without time zone,
    "isActive" boolean DEFAULT true NOT NULL,
    "createdAt" timestamp(3) without time zone DEFAULT CURRENT_TIMESTAMP NOT NULL,
    "updatedAt" timestamp(3) without time zone NOT NULL,
    "isDummy" boolean DEFAULT false NOT NULL
);


ALTER TABLE public."Course" OWNER TO postgres;

--
-- Name: EntranceExam; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public."EntranceExam" (
    id text NOT NULL,
    name text NOT NULL,
    "fullName" text NOT NULL,
    "countryId" text,
    stream public."Stream",
    degree public."DegreeType",
    description text,
    "conductedBy" text,
    frequency text,
    website text,
    "cutoffScore" text,
    "acceptedCutoffs" text,
    "registrationDate" timestamp(3) without time zone,
    "examDate" timestamp(3) without time zone,
    "isFeatured" boolean DEFAULT false NOT NULL,
    "createdAt" timestamp(3) without time zone DEFAULT CURRENT_TIMESTAMP NOT NULL,
    "isDummy" boolean DEFAULT false NOT NULL
);


ALTER TABLE public."EntranceExam" OWNER TO postgres;

--
-- Name: Message; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public."Message" (
    id text NOT NULL,
    "conversationId" text NOT NULL,
    "senderId" text NOT NULL,
    "receiverId" text NOT NULL,
    content text NOT NULL,
    "isRead" boolean DEFAULT false NOT NULL,
    "createdAt" timestamp(3) without time zone DEFAULT CURRENT_TIMESTAMP NOT NULL
);


ALTER TABLE public."Message" OWNER TO postgres;

--
-- Name: Notification; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public."Notification" (
    id text NOT NULL,
    "userId" text NOT NULL,
    type public."NotificationType" NOT NULL,
    message text NOT NULL,
    "isRead" boolean DEFAULT false NOT NULL,
    "createdAt" timestamp(3) without time zone DEFAULT CURRENT_TIMESTAMP NOT NULL
);


ALTER TABLE public."Notification" OWNER TO postgres;

--
-- Name: RecentlyViewed; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public."RecentlyViewed" (
    id text NOT NULL,
    "userId" text NOT NULL,
    "collegeId" text NOT NULL,
    "viewedAt" timestamp(3) without time zone DEFAULT CURRENT_TIMESTAMP NOT NULL
);


ALTER TABLE public."RecentlyViewed" OWNER TO postgres;

--
-- Name: Review; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public."Review" (
    id text NOT NULL,
    "reviewerId" text NOT NULL,
    "collegeId" text NOT NULL,
    "collegeProfileId" text,
    rating integer NOT NULL,
    comment text NOT NULL,
    "createdAt" timestamp(3) without time zone DEFAULT CURRENT_TIMESTAMP NOT NULL
);


ALTER TABLE public."Review" OWNER TO postgres;

--
-- Name: Scholarship; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public."Scholarship" (
    id text NOT NULL,
    name text NOT NULL,
    provider text NOT NULL,
    "countryId" text,
    amount numeric(15,2),
    currency text DEFAULT 'INR'::text NOT NULL,
    deadline timestamp(3) without time zone,
    eligibility text NOT NULL,
    stream public."Stream",
    degree public."DegreeType",
    link text,
    "isFeatured" boolean DEFAULT false NOT NULL,
    "createdAt" timestamp(3) without time zone DEFAULT CURRENT_TIMESTAMP NOT NULL,
    "isDummy" boolean DEFAULT false NOT NULL
);


ALTER TABLE public."Scholarship" OWNER TO postgres;

--
-- Name: Shortlist; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public."Shortlist" (
    id text NOT NULL,
    "userId" text NOT NULL,
    "collegeId" text NOT NULL,
    "courseId" text,
    "createdAt" timestamp(3) without time zone DEFAULT CURRENT_TIMESTAMP NOT NULL
);


ALTER TABLE public."Shortlist" OWNER TO postgres;

--
-- Name: SystemSetting; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public."SystemSetting" (
    id text NOT NULL,
    key text NOT NULL,
    value text NOT NULL,
    "createdAt" timestamp(3) without time zone DEFAULT CURRENT_TIMESTAMP NOT NULL,
    "updatedAt" timestamp(3) without time zone NOT NULL
);


ALTER TABLE public."SystemSetting" OWNER TO postgres;

--
-- Name: User; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public."User" (
    id text NOT NULL,
    "customId" text,
    email text NOT NULL,
    "passwordHash" text NOT NULL,
    "plainPassword" text,
    name text NOT NULL,
    phone text,
    city text,
    country text,
    role public."Role" DEFAULT 'USER'::public."Role" NOT NULL,
    avatar text,
    "isEmailVerified" boolean DEFAULT false NOT NULL,
    "isApproved" boolean DEFAULT false NOT NULL,
    "isSuspended" boolean DEFAULT false NOT NULL,
    "emailVerificationToken" text,
    "passwordResetToken" text,
    "passwordResetExpires" timestamp(3) without time zone,
    "createdAt" timestamp(3) without time zone DEFAULT CURRENT_TIMESTAMP NOT NULL,
    "updatedAt" timestamp(3) without time zone NOT NULL,
    "isDummy" boolean DEFAULT false NOT NULL
);


ALTER TABLE public."User" OWNER TO postgres;

--
-- Name: _ConversationParticipants; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public."_ConversationParticipants" (
    "A" text NOT NULL,
    "B" text NOT NULL
);


ALTER TABLE public."_ConversationParticipants" OWNER TO postgres;

--
-- Data for Name: Accreditation; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public."Accreditation" (id, "collegeId", type, grade, year, "validUntil") FROM stdin;
fc8538e4-fe51-4de2-bff6-d32f0a9fb30d	12b143ac-4be0-4235-af89-2c35fa316335	QS	Rank #1 Education System	\N	\N
17eec3ef-b88d-43f8-a0d9-373029adaacd	9a5846c1-aa46-4003-befe-670e3570d74c	QS	Rank 73 Worldwide	\N	\N
e9893a61-88d1-4cb7-a50b-8a462f791b3e	2d9da9c1-435e-4b97-b567-c3668d49eb5c	QS	Rank 8 Worldwide	\N	\N
6eef40d1-d569-46d0-81f1-0f03f4dcd868	34b38164-4039-46b6-a602-8a959394735e	QS	Top 120 Worldwide	\N	\N
59800147-e9bd-4047-a18d-dd1aa4595774	c3652a89-19b7-438c-8751-86285a87e20a	QS	Rank 41 Worldwide	\N	\N
53d099c8-1624-453a-a6cb-0710c0847109	639f69c0-973d-4582-8d30-f8aaccf685cf	QS	Rank 28 Worldwide	\N	\N
54c927c6-bc79-482c-803a-eefdefbb7ea4	dd641c77-e155-42ff-834e-f7896b6a472e	QS	Rank 7 Worldwide	\N	\N
8a909d5f-d4aa-47e6-bc5c-e4cc458ac4a3	a0b96efa-c8e0-42f4-9189-7090c8b819e7	NAAC	A++	\N	\N
33c20053-3e24-4ab6-b262-64325b60daa3	a0b96efa-c8e0-42f4-9189-7090c8b819e7	NIRF	Rank 1 Engineering	\N	\N
c0b437fe-c991-4897-9593-280312ba19bc	2f5e7ace-7642-4ac0-af4b-61ba7ac5079f	QS	Top 5 Worldwide	\N	\N
3cfb0f18-b327-4db4-88a0-fb5191bdf96c	d59edf10-b2b0-4438-980b-75716710a41e	TIMES	Top 10 Global	\N	\N
2f8c87b4-010b-4e86-b375-466cc777b681	4c014732-21c1-45e7-9c9c-707502013ff5	NAAC	A++	\N	\N
b0018c1b-d6b3-473e-ac75-5afad58015ae	15f78578-e62a-4d51-9488-5b6228412046	NAAC	A++	\N	\N
99040700-122b-4442-a408-587b47e1771f	b01348a7-5eeb-43cc-9c43-1bfb60496d94	QS	Top 15 Global	\N	\N
61e1978d-8ad0-4fe6-90b0-581d081c60a2	c213eba7-4050-4978-9c41-aa8545abfc25	QS	Rank 1 in Canada	\N	\N
b5f9688b-abcc-43ca-8da2-6cb876da583d	106a0f86-be62-4817-bf2c-766a183d05f2	QS	Rank 1 in Germany	\N	\N
\.


--
-- Data for Name: Advertisement; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public."Advertisement" (id, name, "imageUrl", "targetUrl", placement, format, "isExclusive", "isActive", "displayOrder", "clickCount", "createdAt", "updatedAt", "isDummy") FROM stdin;
089f8836-ba49-40e0-a4c7-f8afce215602	Oxford Millennium Global Admissions 2026 [TEST]	https://images.unsplash.com/photo-1562774053-701939374585?auto=format&fit=crop&w=800&q=80	https://apply.oxfordmillennium-test.edu	HOME_ONLY	FULL_WIDTH	f	t	1	14	2026-11-07 10:29:40.055	2026-11-07 10:29:40.055	t
d4d31888-f950-46f2-b01f-27208b890906	Silicon Valley Tech Scholarship Drive [TEST]	https://images.unsplash.com/photo-1541829070764-84a7d30dd3f3?auto=format&fit=crop&w=800&q=80	https://scholarships.sv-test.org	INNER_ONLY	FULL_WIDTH	f	t	2	8	2026-11-07 10:29:40.055	2026-11-07 10:29:40.055	t
708c1c24-e282-477e-aea8-0ae6143f2b09	Cambridge Global Fellowship 2026 [TEST]	https://images.unsplash.com/photo-1523050854058-8df90110c9f1?auto=format&fit=crop&w=800&q=80	https://cambridge-fellowship-test.edu	BOTH	HALF_WIDTH	f	t	3	22	2026-11-07 10:29:40.056	2026-11-07 10:29:40.056	t
4ba33aa8-14e5-49d7-aa8b-c4da6b7ccfec	MIT AI Summer School 2026 [TEST]	https://images.unsplash.com/photo-1517245386807-bb43f82c33c4?auto=format&fit=crop&w=800&q=80	https://ai-summerschool-test.mit.edu	BOTH	HALF_WIDTH	f	t	4	17	2026-11-07 10:29:40.058	2026-11-07 10:29:40.058	t
56ab88c0-9ba0-424d-b4e1-62d998f61ac8	Imperial College London Grant [TEST]	https://images.unsplash.com/photo-1592280771190-3e2e4d571952?auto=format&fit=crop&w=800&q=80	https://imperial-grant-test.ac.uk	HOME_ONLY	QUAD_GRID	f	t	5	5	2026-11-07 10:29:40.058	2026-11-07 10:29:40.058	t
273f6034-88b7-4544-8e0d-1f2615128211	NUS Singapore Executive MBA [TEST]	https://images.unsplash.com/photo-1498243691581-b145c3f54a5a?auto=format&fit=crop&w=800&q=80	https://nus-exec-test.edu.sg	HOME_ONLY	QUAD_GRID	f	t	6	9	2026-11-07 10:29:40.059	2026-11-07 10:29:40.059	t
5cb3b449-bc3b-4dda-9c9d-5bfa6d0e11db	Harvard Winter Research Summit [PAUSED TEST]	https://images.unsplash.com/photo-1509062522246-3755977927d7?auto=format&fit=crop&w=800&q=80	https://harvard-summit-test.edu	HOME_ONLY	FULL_WIDTH	f	f	7	0	2026-11-07 10:29:40.059	2026-11-07 10:29:40.059	t
\.


--
-- Data for Name: Application; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public."Application" (id, "studentId", "collegeId", "courseId", name, email, phone, message, documents, status, "createdAt", "updatedAt", "isDummy") FROM stdin;
4408dfa4-e06c-42de-9de5-d2884702f7b4	ccd2ac80-b8b9-4fa2-87df-3a75b093c453	17af67ea-85aa-42e2-b047-123ddb623850	2676cc24-6fe8-4b0e-94ce-8368ec11ebff	Aarav Sharma (Test Student)	dummy.student.aarav@ilmika-test.com	+91 98765 00001	Applying for B.Tech AI & Robotics early decision cycle 2026.	\N	NEW	2026-11-07 10:29:40.028	2026-11-07 10:29:40.028	t
d57bd9c0-f62c-4bab-b17f-d110d31295b0	ccd2ac80-b8b9-4fa2-87df-3a75b093c453	17af67ea-85aa-42e2-b047-123ddb623850	8a5b1fda-c2d8-425e-8b2e-57b1b015477c	Aarav Sharma (Test Student)	dummy.student.aarav@ilmika-test.com	+91 98765 00001	Submitted application for M.Tech Quantum Computing with GATE scorecard.	\N	SHORTLISTED	2026-11-07 10:29:40.029	2026-11-07 10:29:40.029	t
\.


--
-- Data for Name: City; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public."City" (id, name, slug, "countryId", "createdAt") FROM stdin;
18f88cdd-cb0f-40f1-b2a4-fdeae8186e1a	Copenhagen	copenhagen	72b265fa-1424-4321-9c6a-54381f487357	2026-08-06 11:31:38.253
5e2f781d-6617-48d7-88a8-5144f12f57ca	Stockholm	stockholm	866013f8-7d85-47ea-a004-849c11b6d92e	2026-08-06 11:31:38.256
38177271-b140-4568-a5fa-e0181b803d18	Singapore City	singapore-city	0c37d8a6-0290-45d8-8d14-54350efab602	2026-08-06 11:31:38.257
6f23a952-eb2e-4ebc-b477-690fdc67f523	Helsinki	helsinki	ed38affd-6a9a-43a1-b11b-106c4460e25d	2026-08-06 11:31:38.258
f19e605b-9e62-4977-ac4d-e448defcf112	Seoul	seoul	5e46eb43-614e-4bb0-94a0-f0193090ee06	2026-08-06 11:31:38.259
34b8a754-7e46-41f1-a814-0e6ef258e9ed	Tokyo	tokyo	17dc0eb6-981f-48d2-8ea0-ac59d9069902	2026-08-06 11:31:38.26
ee8abedb-ba01-4518-8091-a7f4200fba21	Zurich	zurich	170a90f3-b57e-4895-8313-524787cb897b	2026-08-06 11:31:38.261
d6e56081-4446-4c57-a399-f16e6db5b517	Mumbai	mumbai	ce5e3907-088a-47dc-96dc-c0f97a3a1558	2026-08-06 11:31:38.262
835da34d-1a6b-4653-bfbd-7a72bdf41e94	New Delhi	new-delhi	ce5e3907-088a-47dc-96dc-c0f97a3a1558	2026-08-06 11:31:38.263
1e2caa20-95fc-43db-8cd4-3c72b1105110	Bengaluru	bengaluru	ce5e3907-088a-47dc-96dc-c0f97a3a1558	2026-08-06 11:31:38.265
ea166f1b-e3d6-43ef-bd57-1980daaefe6c	Boston	boston	9b1d5a6d-5927-4835-a624-e250aee92f6e	2026-08-06 11:31:38.266
38491952-9c41-4b1d-a6b5-2c9ca654c042	London	london	ba6420a3-b3a9-4e52-a44b-edced035691a	2026-08-06 11:31:38.267
9def8e06-32fb-457c-86f5-df528af953e5	Melbourne	melbourne	1c5f96f6-4093-4c54-ad98-73a0acedd141	2026-08-06 11:31:38.268
04db5d5a-83b3-47ad-bd66-36732f9d634b	Toronto	toronto	6633457c-a556-4a4e-903f-c91101c44756	2026-08-06 11:31:38.269
bd6584b3-94b6-4dd5-b171-8480628af831	Munich	munich	1ab2025e-3eba-4998-a98d-a55ab0580f53	2026-08-06 11:31:38.27
\.


--
-- Data for Name: College; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public."College" (id, name, slug, description, "collegeType", "countryId", "cityId", state, address, pincode, latitude, longitude, website, phone, email, "establishedYear", "totalStudents", "campusArea", gender, affiliation, "nirfRanking", "qsRanking", "timesRanking", "isVerified", "isFeatured", status, "rejectionReason", "viewCount", "ownerId", "createdAt", "updatedAt", "entranceExamDetails", "hasEntranceExam", "hasScholarship", "scholarshipDetails", "isDummy") FROM stdin;
12b143ac-4be0-4235-af89-2c35fa316335	University of Copenhagen	university-of-copenhagen	The University of Copenhagen is the oldest university and research institution in Denmark and World Rank #1 Education System. Founded in 1479, it is globally renowned for science, medicine, and sustainability.	INTERNATIONAL	72b265fa-1424-4321-9c6a-54381f487357	18f88cdd-cb0f-40f1-b2a4-fdeae8186e1a	\N	Nørregade 10, 1165 København, Denmark	\N	\N	\N	\N	\N	\N	1479	37000	4 City Campuses	CO_ED	International Alliance of Research Universities	\N	107	\N	t	t	ACTIVE	\N	0	e03457f4-beab-4095-92fc-c7738ef9517a	2026-08-06 11:31:38.312	2026-08-06 11:31:38.312	\N	f	f	\N	f
9a5846c1-aa46-4003-befe-670e3570d74c	KTH Royal Institute of Technology	kth-royal-institute	KTH Royal Institute of Technology in Stockholm is Sweden's largest and oldest technical university, ranked World Rank #2 Education System and famous for engineering innovation.	INTERNATIONAL	866013f8-7d85-47ea-a004-849c11b6d92e	5e2f781d-6617-48d7-88a8-5144f12f57ca	\N	Brinellvägen 8, 114 28 Stockholm, Sweden	\N	\N	\N	\N	\N	\N	1827	13500	Main Campus Valhallavägen	CO_ED	Nordic Five Tech	\N	73	\N	t	t	ACTIVE	\N	0	e03457f4-beab-4095-92fc-c7738ef9517a	2026-08-06 11:31:38.328	2026-08-06 11:31:38.328	\N	f	f	\N	f
2d9da9c1-435e-4b97-b567-c3668d49eb5c	National University of Singapore (NUS)	nus-singapore	National University of Singapore (NUS) is Singapore's flagship university and World Rank #1 education destination. Ranked 8th globally by QS, NUS offers global education in AI, technology, business, and medicine.	INTERNATIONAL	0c37d8a6-0290-45d8-8d14-54350efab602	38177271-b140-4568-a5fa-e0181b803d18	\N	21 Lower Kent Ridge Rd, Singapore 119077	\N	\N	\N	\N	\N	\N	1905	38000	370 Acres	CO_ED	Autonomous Flagship University	\N	8	\N	t	t	ACTIVE	\N	0	e03457f4-beab-4095-92fc-c7738ef9517a	2026-08-06 11:31:38.334	2026-08-06 11:31:38.334	\N	f	f	\N	f
34b38164-4039-46b6-a602-8a959394735e	University of Helsinki	university-of-helsinki	The University of Helsinki is Finland's oldest and largest institution of academic education, world-renowned for innovation, research, and educational excellence.	INTERNATIONAL	ed38affd-6a9a-43a1-b11b-106c4460e25d	6f23a952-eb2e-4ebc-b477-690fdc67f523	\N	Yliopistonkatu 4, 00100 Helsinki, Finland	\N	\N	\N	\N	\N	\N	1640	31000	Urban Campuses	CO_ED	League of European Research Universities	\N	115	\N	t	t	ACTIVE	\N	0	e03457f4-beab-4095-92fc-c7738ef9517a	2026-08-06 11:31:38.337	2026-08-06 11:31:38.337	\N	f	f	\N	f
c3652a89-19b7-438c-8751-86285a87e20a	Seoul National University (SNU)	snu-seoul	Seoul National University is South Korea's premier national research university. Located in Seoul, SNU is widely considered the most prestigious university in South Korea.	INTERNATIONAL	5e46eb43-614e-4bb0-94a0-f0193090ee06	f19e605b-9e62-4977-ac4d-e448defcf112	\N	1 Gwanak-ro, Gwanak-gu, Seoul, South Korea	\N	\N	\N	\N	\N	\N	1946	28000	Gwanak Campus	CO_ED	Flagship Korean National University	\N	41	\N	t	t	ACTIVE	\N	0	e03457f4-beab-4095-92fc-c7738ef9517a	2026-08-06 11:31:38.34	2026-08-06 11:31:38.34	\N	f	f	\N	f
639f69c0-973d-4582-8d30-f8aaccf685cf	The University of Tokyo	university-of-tokyo	The University of Tokyo is a premier public research university in Tokyo, Japan. Known as Todai, it is the top-ranked university in Japan and Asia's foremost institute for science and technology.	INTERNATIONAL	17dc0eb6-981f-48d2-8ea0-ac59d9069902	34b8a754-7e46-41f1-a814-0e6ef258e9ed	\N	7-3-1 Hongo, Bunkyo-ku, Tokyo, Japan	\N	\N	\N	\N	\N	\N	1877	28000	Hongo Campus	CO_ED	National University Corporation	\N	28	\N	t	t	ACTIVE	\N	0	e03457f4-beab-4095-92fc-c7738ef9517a	2026-08-06 11:31:38.344	2026-08-06 11:31:38.344	\N	f	f	\N	f
dd641c77-e155-42ff-834e-f7896b6a472e	ETH Zurich	eth-zurich	ETH Zurich is a public research university in Zürich, Switzerland. Consistently ranked among the top 10 universities in the world, ETH Zurich is world-famous for engineering and natural sciences.	INTERNATIONAL	170a90f3-b57e-4895-8313-524787cb897b	ee8abedb-ba01-4518-8091-a7f4200fba21	\N	Rämistrasse 101, 8092 Zürich, Switzerland	\N	\N	\N	\N	\N	\N	1855	24000	Zentrum & Hönggerberg	CO_ED	ETH Domain	\N	7	\N	t	t	ACTIVE	\N	0	e03457f4-beab-4095-92fc-c7738ef9517a	2026-08-06 11:31:38.348	2026-08-06 11:31:38.348	\N	f	f	\N	f
a0b96efa-c8e0-42f4-9189-7090c8b819e7	Indian Institute of Technology Bombay (IIT Bombay)	iit-bombay	Indian Institute of Technology Bombay is a premier public technical research university located in Powai, Mumbai. Recognized as an Institute of Eminence, IIT Bombay is globally acclaimed for engineering, technology, and computer science education.	GOVERNMENT	ce5e3907-088a-47dc-96dc-c0f97a3a1558	d6e56081-4446-4c57-a399-f16e6db5b517	\N	Powai, Mumbai, Maharashtra 400076	\N	\N	\N	\N	\N	\N	1958	13000	550 Acres	CO_ED	Autonomous Institute of Eminence	1	118	\N	t	t	ACTIVE	\N	0	294f90e3-c6ed-4f74-8548-f949dabfcbc7	2026-08-06 11:31:38.351	2026-08-06 11:31:38.351	\N	f	f	\N	f
2f5e7ace-7642-4ac0-af4b-61ba7ac5079f	Harvard University	harvard-university	Harvard University is a private Ivy League research university in Cambridge, Massachusetts. Founded in 1636, Harvard is the oldest institution of higher learning in the United States and among the most prestigious in the world.	INTERNATIONAL	9b1d5a6d-5927-4835-a624-e250aee92f6e	ea166f1b-e3d6-43ef-bd57-1980daaefe6c	\N	Cambridge, MA 02138, United States	\N	\N	\N	\N	\N	\N	1636	23000	5090 Acres	CO_ED	Ivy League	\N	4	2	t	t	ACTIVE	\N	0	e03457f4-beab-4095-92fc-c7738ef9517a	2026-08-06 11:31:38.354	2026-08-06 11:31:38.354	\N	f	f	\N	f
d59edf10-b2b0-4438-980b-75716710a41e	Imperial College London	imperial-college-london	Imperial College London is a world-class university focusing exclusively on science, engineering, medicine and business. Known for groundbreaking research and innovation in STEM fields.	INTERNATIONAL	ba6420a3-b3a9-4e52-a44b-edced035691a	38491952-9c41-4b1d-a6b5-2c9ca654c042	\N	South Kensington, London SW7 2AZ, UK	\N	\N	\N	\N	\N	\N	1907	20000	120 Acres	CO_ED	Russell Group	\N	6	8	t	t	ACTIVE	\N	0	e03457f4-beab-4095-92fc-c7738ef9517a	2026-08-06 11:31:38.358	2026-08-06 11:31:38.358	\N	f	f	\N	f
4c014732-21c1-45e7-9c9c-707502013ff5	Indian Institute of Technology Delhi (IIT Delhi)	iit-delhi	Indian Institute of Technology Delhi is a public technical university located in Hauz Khas, New Delhi. Declared as an Institute of Eminence, it is renowned for cutting-edge engineering research, technology, and science.	GOVERNMENT	ce5e3907-088a-47dc-96dc-c0f97a3a1558	835da34d-1a6b-4653-bfbd-7a72bdf41e94	\N	Hauz Khas, New Delhi 110016, India	\N	\N	\N	\N	\N	\N	1961	11000	320 Acres	CO_ED	Autonomous Institute of Eminence	2	150	\N	t	t	ACTIVE	\N	0	e03457f4-beab-4095-92fc-c7738ef9517a	2026-08-06 11:31:38.362	2026-08-06 11:31:38.362	\N	f	f	\N	f
15f78578-e62a-4d51-9488-5b6228412046	Indian Institute of Science (IISc)	iisc-bengaluru	Indian Institute of Science is a premier public university for scientific research and higher education located in Bengaluru, Karnataka.	GOVERNMENT	ce5e3907-088a-47dc-96dc-c0f97a3a1558	1e2caa20-95fc-43db-8cd4-3c72b1105110	\N	CV Raman Rd, Bengaluru, Karnataka 560012	\N	\N	\N	\N	\N	\N	1909	4500	440 Acres	CO_ED	Deemed University	1	225	\N	t	t	ACTIVE	\N	0	e03457f4-beab-4095-92fc-c7738ef9517a	2026-08-06 11:31:38.366	2026-08-06 11:31:38.366	\N	f	f	\N	f
b01348a7-5eeb-43cc-9c43-1bfb60496d94	The University of Melbourne	university-of-melbourne	The University of Melbourne is a public research university located in Melbourne, Australia. Founded in 1853, it is Australia's second oldest university.	INTERNATIONAL	1c5f96f6-4093-4c54-ad98-73a0acedd141	9def8e06-32fb-457c-86f5-df528af953e5	\N	Parkville VIC 3010, Australia	\N	\N	\N	\N	\N	\N	1853	52000	200 Acres	CO_ED	Group of Eight	\N	14	\N	t	t	ACTIVE	\N	0	e03457f4-beab-4095-92fc-c7738ef9517a	2026-08-06 11:31:38.368	2026-08-06 11:31:38.368	\N	f	f	\N	f
c213eba7-4050-4978-9c41-aa8545abfc25	University of Toronto	university-of-toronto	The University of Toronto is a public research university in Toronto, Ontario, Canada, surrounding Queen's Park. Renowned for artificial intelligence and medical advancements.	INTERNATIONAL	6633457c-a556-4a4e-903f-c91101c44756	04db5d5a-83b3-47ad-bd66-36732f9d634b	\N	27 King's College Cir, Toronto, ON M5S 1A1, Canada	\N	\N	\N	\N	\N	\N	1827	64000	180 Acres	CO_ED	U15 Association of Canadian Universities	\N	21	\N	t	t	ACTIVE	\N	0	e03457f4-beab-4095-92fc-c7738ef9517a	2026-08-06 11:31:38.372	2026-08-06 11:31:38.372	\N	f	f	\N	f
106a0f86-be62-4817-bf2c-766a183d05f2	Technical University of Munich (TUM)	tum-munich	Technical University of Munich is one of Europe's top universities. It is committed to excellence in research and teaching, interdisciplinary education and active promotion of promising young scientists.	INTERNATIONAL	1ab2025e-3eba-4998-a98d-a55ab0580f53	bd6584b3-94b6-4dd5-b171-8480628af831	\N	Arcisstraße 21, 80333 München, Germany	\N	\N	\N	\N	\N	\N	1868	50000	150 Acres	CO_ED	TU9 Universities	\N	37	\N	t	t	ACTIVE	\N	0	e03457f4-beab-4095-92fc-c7738ef9517a	2026-08-06 11:31:38.375	2026-08-06 11:31:38.375	\N	f	f	\N	f
cc89d0d9-fdae-43c3-ad29-f0e9bca856d6	Cambridge International School of Business [TEST]	cambridge-intl-business-test-1794047379943	New business school offering globally accredited dual-degree MBA and executive management programs.	PRIVATE	ce5e3907-088a-47dc-96dc-c0f97a3a1558	d6e56081-4446-4c57-a399-f16e6db5b517	Karnataka	Corporate Hub Avenue, Whitefield	560066	\N	\N	https://cambridge-biz-test.edu	\N	\N	2018	1200	\N	CO_ED	\N	\N	\N	\N	f	f	PENDING_VERIFICATION	\N	0	2b35632b-9442-4c72-8518-b4fe536f4358	2026-11-07 10:29:39.947	2026-11-07 10:29:39.947	\N	f	f	\N	t
f2109202-22bd-49a6-a83c-8d3dec248e2c	Metropolitan Academy of Arts & Design [TEST]	metro-arts-design-test-1794047379943	Contemporary arts, animation, architecture, and interior design studio academy.	PRIVATE	ce5e3907-088a-47dc-96dc-c0f97a3a1558	d6e56081-4446-4c57-a399-f16e6db5b517	Karnataka	Art District Road, Indiranagar	\N	\N	\N	\N	\N	\N	\N	\N	\N	CO_ED	\N	\N	\N	\N	f	f	DRAFT	\N	0	2b35632b-9442-4c72-8518-b4fe536f4358	2026-11-07 10:29:39.948	2026-11-07 10:29:39.948	\N	f	f	\N	t
17af67ea-85aa-42e2-b047-123ddb623850	Imperial Global Institute of Technology [TEST]	imperial-global-tech-test-1794047379943	Premier autonomous engineering and technology institution specializing in advanced AI, computing, and aerospace systems.	AUTONOMOUS	ce5e3907-088a-47dc-96dc-c0f97a3a1558	d6e56081-4446-4c57-a399-f16e6db5b517	Karnataka	7th Tech Boulevard, Electronic City Phase 1	560100	\N	\N	https://imperial-global-test.edu	+91 80 2345 6789	admissions@imperial-global-test.edu	1998	4500	85 acres	CO_ED	\N	14	220	\N	t	t	ACTIVE	\N	0	2b35632b-9442-4c72-8518-b4fe536f4358	2026-11-07 10:29:39.946	2026-11-07 10:29:39.946	\N	f	f	\N	t
\.


--
-- Data for Name: CollegeEnquiry; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public."CollegeEnquiry" (id, "studentId", "collegeId", "courseId", name, email, phone, message, status, "createdAt", "updatedAt", "isDummy") FROM stdin;
f4ca79c3-fbee-4e5f-98f7-2bebea0d5fe7	ccd2ac80-b8b9-4fa2-87df-3a75b093c453	17af67ea-85aa-42e2-b047-123ddb623850	2676cc24-6fe8-4b0e-94ce-8368ec11ebff	Aarav Sharma (Test Student)	dummy.student.aarav@ilmika-test.com	+91 98765 00001	Requesting fee structure brochure and hostel accommodation details for international scholars.	NEW	2026-11-07 10:29:40.031	2026-11-07 10:29:40.031	t
32f19523-a8d5-46e0-b883-ba0a7f80a171	ccd2ac80-b8b9-4fa2-87df-3a75b093c453	cc89d0d9-fdae-43c3-ad29-f0e9bca856d6	864ff577-bbee-4e4a-8778-7ba2859cdd64	Aarav Sharma (Test Student)	dummy.student.aarav@ilmika-test.com	+91 98765 00001	Inquiring regarding corporate sponsorship and weekend hybrid schedule for Executive MBA.	RESPONDED	2026-11-07 10:29:40.032	2026-11-07 10:29:40.032	t
\.


--
-- Data for Name: CollegeFacility; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public."CollegeFacility" (id, "collegeId", name, icon) FROM stdin;
f87bba93-a947-43d7-81cb-24f664102533	12b143ac-4be0-4235-af89-2c35fa316335	Copenhagen University Library	\N
fc134e66-82e8-4150-bbf1-b112fd8f7ce9	12b143ac-4be0-4235-af89-2c35fa316335	Science Campus	\N
3e4961c5-9743-477a-9d1c-d905d3e00fab	12b143ac-4be0-4235-af89-2c35fa316335	Niels Bohr Institute	\N
771cc4c1-33f4-4781-a40c-695407a45bbc	9a5846c1-aa46-4003-befe-670e3570d74c	KTH Innovation Hub	\N
ece3ef61-9576-454f-8653-c6fcf57c39b9	9a5846c1-aa46-4003-befe-670e3570d74c	Electrum Cleanroom	\N
b5e4d2a0-8e43-427d-9088-6f9b19c16ff5	9a5846c1-aa46-4003-befe-670e3570d74c	Supercomputing Center	\N
99dab45f-e419-4b64-bed9-6213742b4f8b	2d9da9c1-435e-4b97-b567-c3668d49eb5c	University Town	\N
5bb95e11-9942-40a6-be73-c05f6f5860c2	2d9da9c1-435e-4b97-b567-c3668d49eb5c	Central Library	\N
46f4bbd0-6842-4eda-9a95-0efce0b63382	2d9da9c1-435e-4b97-b567-c3668d49eb5c	Supercomputing Center	\N
8af75d8c-41d2-4516-8953-2aabcdadce84	2d9da9c1-435e-4b97-b567-c3668d49eb5c	Incubation Hub	\N
0975b824-7a03-4d58-bc5f-9e5abb465fad	34b38164-4039-46b6-a602-8a959394735e	Helsinki University Library	\N
71d98b85-ef59-45dd-abe3-538281797251	34b38164-4039-46b6-a602-8a959394735e	Kumpula Science Campus	\N
f6885360-549f-4286-b2fe-db6c2ebb4173	34b38164-4039-46b6-a602-8a959394735e	Meilahti Medical Campus	\N
1d9914d1-26cb-4d92-b841-c68d9133aeb4	c3652a89-19b7-438c-8751-86285a87e20a	SNU Main Library	\N
92a779c8-11d0-4118-bfe1-310e27ffc59d	c3652a89-19b7-438c-8751-86285a87e20a	AI Research Institute	\N
5db0ba9c-212d-4cd8-90b8-303d42175016	c3652a89-19b7-438c-8751-86285a87e20a	Semiconductor Cleanrooms	\N
44e99e5c-c291-4f96-9beb-61d3aef27cd6	639f69c0-973d-4582-8d30-f8aaccf685cf	Hongo Central Library	\N
6e9c6be8-5d93-46b8-a1f9-7f512101e2f6	639f69c0-973d-4582-8d30-f8aaccf685cf	Institute for Cosmic Ray Research	\N
237e823d-5bec-467d-bbf0-426d983861a2	639f69c0-973d-4582-8d30-f8aaccf685cf	Todai Innovation Park	\N
61a218aa-636e-4524-a2c1-18e334710900	dd641c77-e155-42ff-834e-f7896b6a472e	ETH Library	\N
d0f356da-b2b2-4092-a6ec-95fa9af1d6cf	dd641c77-e155-42ff-834e-f7896b6a472e	CS Quantum Lab	\N
2220ddbc-2e5d-4bdb-be14-c63ddb923a91	dd641c77-e155-42ff-834e-f7896b6a472e	AI Center	\N
4a56c177-2f2f-4ea2-a99c-5fb75bdb3c10	a0b96efa-c8e0-42f4-9189-7090c8b819e7	Hostels & Dining	\N
4ea7a7ed-f292-4f72-95b7-fa9e8993118e	a0b96efa-c8e0-42f4-9189-7090c8b819e7	Central Library	\N
5a359cd7-596f-469a-b6e2-b65e73729a41	a0b96efa-c8e0-42f4-9189-7090c8b819e7	Sports Complex	\N
29cf071e-bbf6-4888-8fcf-55fec9e327eb	a0b96efa-c8e0-42f4-9189-7090c8b819e7	High-Performance Computing Lab	\N
7f23bbb7-0f04-405c-ad07-6512ffe1a459	a0b96efa-c8e0-42f4-9189-7090c8b819e7	Incubation Center	\N
7c0c2ef2-98c0-470d-8493-fd7c8e6f1cbe	2f5e7ace-7642-4ac0-af4b-61ba7ac5079f	Widener Library	\N
76fd77a5-f260-484f-bc6d-91bb92b8b39a	2f5e7ace-7642-4ac0-af4b-61ba7ac5079f	Harvard Innovation Lab	\N
34d8abaf-4d66-4457-b977-b65dcc137ff3	2f5e7ace-7642-4ac0-af4b-61ba7ac5079f	Athletic Facilities	\N
6e931918-2e63-4dd2-881b-b49e40797195	2f5e7ace-7642-4ac0-af4b-61ba7ac5079f	Harvard Art Museums	\N
27992c60-6377-42a4-8666-807a0b42ebbe	d59edf10-b2b0-4438-980b-75716710a41e	Advanced Engineering Labs	\N
e1397e2f-2881-4a9b-a6c5-52b41f4532f7	d59edf10-b2b0-4438-980b-75716710a41e	Medical Training Center	\N
a8aac5d4-9ca3-45f8-aa11-860067c1f004	d59edf10-b2b0-4438-980b-75716710a41e	Library	\N
c010442f-93f8-4966-83a6-30689c623072	d59edf10-b2b0-4438-980b-75716710a41e	Enterprise Lab	\N
65dc3b2d-2abc-4a24-9434-f42f2a366700	4c014732-21c1-45e7-9c9c-707502013ff5	Supercomputing Center	\N
00536373-4275-4ccf-9a76-5f14b865785b	4c014732-21c1-45e7-9c9c-707502013ff5	Central Library	\N
96d32a21-4f80-4eb3-8948-132d3e8271d8	4c014732-21c1-45e7-9c9c-707502013ff5	Research Park	\N
a346e99a-4cb9-4dcd-a582-0bde8bb749ec	4c014732-21c1-45e7-9c9c-707502013ff5	Hostels	\N
9f9f9d02-ff0e-478f-ae26-16c0421684b4	15f78578-e62a-4d51-9488-5b6228412046	Biological Sciences Labs	\N
5d050200-59a8-4f90-af8c-2c5623ddd654	15f78578-e62a-4d51-9488-5b6228412046	Nanotechnology Center	\N
356d7f89-1849-40d6-97b9-ece490f45bd5	15f78578-e62a-4d51-9488-5b6228412046	Main Library	\N
34b4a87f-dcac-4691-a1aa-5e0f3ede6774	b01348a7-5eeb-43cc-9c43-1bfb60496d94	Baillieu Library	\N
16c493d4-2ebb-4997-985b-678bf0eb6acd	b01348a7-5eeb-43cc-9c43-1bfb60496d94	Melbourne BioDesign Lab	\N
850825e1-5714-4106-a7c2-303d40fab2ea	b01348a7-5eeb-43cc-9c43-1bfb60496d94	Sports Center	\N
ea11c23b-395b-4b47-b2fe-7c850dd36efb	c213eba7-4050-4978-9c41-aa8545abfc25	Robarts Library	\N
601ce3d5-ef11-426a-91f7-1baa35fb5222	c213eba7-4050-4978-9c41-aa8545abfc25	MaRS Innovation Hub	\N
ce8c1687-3d72-49cf-bbcf-683fe5ab7e05	c213eba7-4050-4978-9c41-aa8545abfc25	Athletic Complex	\N
632f1898-9580-401f-a421-7b5e44bb124c	106a0f86-be62-4817-bf2c-766a183d05f2	Garching Research Center	\N
29f0732b-e366-4022-b9db-27eea0cc602a	106a0f86-be62-4817-bf2c-766a183d05f2	TUM Venture Labs	\N
081cad8b-cdb9-4edd-95e9-4b5e070c51ef	106a0f86-be62-4817-bf2c-766a183d05f2	Library	\N
\.


--
-- Data for Name: CollegeImage; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public."CollegeImage" (id, "collegeId", url, "publicId", "altText", category, "isPrimary", "sortOrder", "createdAt") FROM stdin;
b74ce3fa-795b-4762-a356-b48ac13d1d7c	12b143ac-4be0-4235-af89-2c35fa316335	https://images.unsplash.com/photo-1513622470522-26c3c8a854bc?auto=format&fit=crop&w=1200&q=80	\N	\N	EXTERIOR	t	0	2026-08-06 11:31:38.312
45e74b06-6413-4dd0-b0d3-f22821154e4c	9a5846c1-aa46-4003-befe-670e3570d74c	https://images.unsplash.com/photo-1509356843151-3e7d96241e11?auto=format&fit=crop&w=1200&q=80	\N	\N	EXTERIOR	t	0	2026-08-06 11:31:38.328
603eecd9-3cdf-45b4-b3cc-de908a06638d	2d9da9c1-435e-4b97-b567-c3668d49eb5c	https://images.unsplash.com/photo-1525625293386-3f8f99389edd?auto=format&fit=crop&w=1200&q=80	\N	\N	EXTERIOR	t	0	2026-08-06 11:31:38.334
c37cd01d-bf45-447f-b0cb-9970560a22a7	34b38164-4039-46b6-a602-8a959394735e	https://images.unsplash.com/photo-1538332576228-eb5b4c4de6f5?auto=format&fit=crop&w=1200&q=80	\N	\N	EXTERIOR	t	0	2026-08-06 11:31:38.337
793c35f1-6682-4d9c-94f8-16ec1eb71a30	c3652a89-19b7-438c-8751-86285a87e20a	https://images.unsplash.com/photo-1538485199708-07d744a67b8d?auto=format&fit=crop&w=1200&q=80	\N	\N	EXTERIOR	t	0	2026-08-06 11:31:38.34
33ad5eb1-8ffb-421b-a003-56f482fdc766	639f69c0-973d-4582-8d30-f8aaccf685cf	https://images.unsplash.com/photo-1493976040374-85c8e12f0c0e?auto=format&fit=crop&w=1200&q=80	\N	\N	EXTERIOR	t	0	2026-08-06 11:31:38.344
d86ac384-f9f7-4596-bdf8-d65dca37d2f0	dd641c77-e155-42ff-834e-f7896b6a472e	https://images.unsplash.com/photo-1530122037265-a5f1f91d3b99?auto=format&fit=crop&w=1200&q=80	\N	\N	EXTERIOR	t	0	2026-08-06 11:31:38.348
d0efecf7-10a3-478e-a45e-8d43b710c33f	a0b96efa-c8e0-42f4-9189-7090c8b819e7	https://images.unsplash.com/photo-1562774053-701939374585?auto=format&fit=crop&w=1200&q=80	\N	\N	EXTERIOR	t	0	2026-08-06 11:31:38.351
b2cafb55-2fb1-43ef-9a9d-5ee61fd1edd4	a0b96efa-c8e0-42f4-9189-7090c8b819e7	https://images.unsplash.com/photo-1541339907198-e08756dedf3f?auto=format&fit=crop&w=800&q=80	\N	\N	EXTERIOR	f	1	2026-08-06 11:31:38.351
e15c97fa-59be-41e9-836d-a569df6769b1	2f5e7ace-7642-4ac0-af4b-61ba7ac5079f	https://images.unsplash.com/photo-1509062522246-3755977927d7?auto=format&fit=crop&w=1200&q=80	\N	\N	EXTERIOR	t	0	2026-08-06 11:31:38.354
e835629c-02bf-42d8-aed8-4fe5c1ab5125	2f5e7ace-7642-4ac0-af4b-61ba7ac5079f	https://images.unsplash.com/photo-1607237138185-eedd9c632b0b?auto=format&fit=crop&w=800&q=80	\N	\N	EXTERIOR	f	1	2026-08-06 11:31:38.354
be6bcca7-2dee-4e2a-b540-7a12f77ca2f8	d59edf10-b2b0-4438-980b-75716710a41e	https://images.unsplash.com/photo-1541339907198-e08756dedf3f?auto=format&fit=crop&w=1200&q=80	\N	\N	EXTERIOR	t	0	2026-08-06 11:31:38.358
0dcb6aa1-5ef5-4521-9818-3b3392e305dc	4c014732-21c1-45e7-9c9c-707502013ff5	https://images.unsplash.com/photo-1541339907198-e08756dedf3f?auto=format&fit=crop&w=1200&q=80	\N	\N	EXTERIOR	t	0	2026-08-06 11:31:38.362
729870fc-5b9b-49a7-8b9f-cb895c1cf4fe	15f78578-e62a-4d51-9488-5b6228412046	https://images.unsplash.com/photo-1523240795612-9a054b0db644?auto=format&fit=crop&w=1200&q=80	\N	\N	EXTERIOR	t	0	2026-08-06 11:31:38.366
043a8e14-5ec1-4a07-950d-d554222f85bc	b01348a7-5eeb-43cc-9c43-1bfb60496d94	https://images.unsplash.com/photo-1523050854058-8df90110c9f1?auto=format&fit=crop&w=1200&q=80	\N	\N	EXTERIOR	t	0	2026-08-06 11:31:38.368
2b5d9dc9-2b87-45e9-8438-6ac836befe71	c213eba7-4050-4978-9c41-aa8545abfc25	https://images.unsplash.com/photo-1562774053-701939374585?auto=format&fit=crop&w=1200&q=80	\N	\N	EXTERIOR	t	0	2026-08-06 11:31:38.372
c70482b1-900f-427c-a42b-224e76b8dd58	106a0f86-be62-4817-bf2c-766a183d05f2	https://images.unsplash.com/photo-1541339907198-e08756dedf3f?auto=format&fit=crop&w=1200&q=80	\N	\N	EXTERIOR	t	0	2026-08-06 11:31:38.375
\.


--
-- Data for Name: CollegeProfile; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public."CollegeProfile" (id, "userId", "organizationName", designation, bio, "ratingAverage", "isFeatured", "createdAt", "updatedAt") FROM stdin;
59824b4d-6967-4b07-ac84-10068a19b183	294f90e3-c6ed-4f74-8548-f949dabfcbc7	Indian Institute of Technology Bombay	Head of Admissions	Official admissions desk for IIT Bombay.	4.9	t	2026-08-06 11:31:38.096	2026-08-06 11:31:38.096
f65bb314-3a0b-4849-b16f-91e974f1dbed	b8045413-b9ac-4c6d-bb48-4f9edab60889	Ink EduVerse International Advisory	Senior Counsellor	Specialist in overseas university applications & scholarships.	5	t	2026-08-06 11:31:38.106	2026-08-06 11:31:38.106
\.


--
-- Data for Name: CollegeReport; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public."CollegeReport" (id, "collegeId", "reporterId", reason, details, "createdAt", "isDummy") FROM stdin;
7b894d74-682b-4367-8da0-a003377f648d	17af67ea-85aa-42e2-b047-123ddb623850	ccd2ac80-b8b9-4fa2-87df-3a75b093c453	INCORRECT_INFORMATION	[TEST DUMMY REPORT] Verification sample report testing admin moderation queue.	2026-11-07 10:29:40.067	t
\.


--
-- Data for Name: Conversation; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public."Conversation" (id, "collegeId", "createdAt", "updatedAt") FROM stdin;
\.


--
-- Data for Name: CounsellingSession; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public."CounsellingSession" (id, "studentId", "collegeId", date, "timeSlot", type, status, notes, "meetingLink", "createdAt", "updatedAt") FROM stdin;
\.


--
-- Data for Name: Country; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public."Country" (id, name, code, flag, "createdAt") FROM stdin;
cbed723b-dd6d-4208-b342-8864ea59afb7	Afghanistan	AF	🇦🇫	2026-08-06 11:31:38.108
cc235922-53d6-42d6-a166-b9420d2b6b84	Albania	AL	🇦🇱	2026-08-06 11:31:38.111
1c8f707c-e5af-4875-acf9-8c74aa494ebc	Algeria	DZ	🇩🇿	2026-08-06 11:31:38.112
782f6d0e-e4e2-4cef-af8c-adad6af4c8b4	Andorra	AD	🇦🇩	2026-08-06 11:31:38.113
7c1641be-2291-41ca-98d8-4dff60a99295	Angola	AO	🇦🇴	2026-08-06 11:31:38.114
83c31e46-a864-4e45-8d13-8b76916bada4	Antigua and Barbuda	AG	🇦🇬	2026-08-06 11:31:38.115
a95fcb72-ca08-4155-bd74-909f588f6075	Argentina	AR	🇦🇷	2026-08-06 11:31:38.117
8b0dd8c0-4f40-46d6-9bff-5b5cbfd8b8df	Armenia	AM	🇦🇲	2026-08-06 11:31:38.118
1c5f96f6-4093-4c54-ad98-73a0acedd141	Australia	AU	🇦🇺	2026-08-06 11:31:38.118
4c0d8563-d534-4d3d-82a5-5eb9f15c9d15	Austria	AT	🇦🇹	2026-08-06 11:31:38.119
0832c07e-821b-44ad-be03-24329ce3da57	Azerbaijan	AZ	🇦🇿	2026-08-06 11:31:38.12
49dd80c9-3b1b-45ab-9d52-60d44428241e	Bahamas	BS	🇧🇸	2026-08-06 11:31:38.121
2b63873b-2b13-4881-ae4e-58df2acf70a8	Bahrain	BH	🇧🇭	2026-08-06 11:31:38.122
8318bcb6-e369-413d-a0c1-7f69f96dba8e	Bangladesh	BD	🇧🇩	2026-08-06 11:31:38.122
8d109d33-beb0-4f1e-a2cf-fba411688a09	Barbados	BB	🇧🇧	2026-08-06 11:31:38.123
3bc2d0fd-272a-4b95-96aa-bbc4275d5dca	Belarus	BY	🇧🇾	2026-08-06 11:31:38.124
ccef1b47-94d1-44d7-b7c1-8d5dca41c0fd	Belgium	BE	🇧🇪	2026-08-06 11:31:38.125
9c60d24d-dde6-4361-8216-536e389a8024	Belize	BZ	🇧🇿	2026-08-06 11:31:38.125
298f3e2f-fe75-4d48-909f-33450584e139	Benin	BJ	🇧🇯	2026-08-06 11:31:38.126
7b71f488-c3e5-40ec-84c4-75952c41ff14	Bhutan	BT	🇧🇹	2026-08-06 11:31:38.127
8612d3ca-3732-4ac4-9eba-7f07e093178a	Bolivia	BO	🇧🇴	2026-08-06 11:31:38.128
deabb3b2-12ff-4940-bea7-3d2964b1bc82	Bosnia and Herzegovina	BA	🇧🇦	2026-08-06 11:31:38.128
6542d069-4b6a-4218-80c8-5839e7e62509	Botswana	BW	🇧🇼	2026-08-06 11:31:38.129
f6482639-740e-4888-91ed-391c26dc06b3	Brazil	BR	🇧🇷	2026-08-06 11:31:38.131
b18f3676-1eb7-47d0-af4c-9d63cd4ff5d3	Brunei	BN	🇧🇳	2026-08-06 11:31:38.132
22b22559-7ea0-4bcb-95d7-3cb817fdc8d8	Bulgaria	BG	🇧🇬	2026-08-06 11:31:38.132
013fafc4-de05-4594-b19d-236f85af5363	Burkina Faso	BF	🇧🇫	2026-08-06 11:31:38.133
a2745175-934e-4b27-8afa-85945d1b129e	Burundi	BI	🇧🇮	2026-08-06 11:31:38.134
2d5474e9-fea7-4d7b-9f12-b44a37b6eec1	Cabo Verde	CV	🇨🇻	2026-08-06 11:31:38.135
8da282a5-ddb9-47dc-900d-cb0d2ec94cca	Cambodia	KH	🇰🇭	2026-08-06 11:31:38.135
b685a828-90b6-431e-8a21-f043245505ae	Cameroon	CM	🇨🇲	2026-08-06 11:31:38.136
6633457c-a556-4a4e-903f-c91101c44756	Canada	CA	🇨🇦	2026-08-06 11:31:38.136
f447c659-5db0-4b0d-8c38-7083c27cb407	Central African Republic	CF	🇨🇫	2026-08-06 11:31:38.137
ab79d827-808f-4201-8140-24d4f453499a	Chad	TD	🇹🇩	2026-08-06 11:31:38.138
34b30e20-ad60-4a4d-942f-d086dc320ec9	Chile	CL	🇨🇱	2026-08-06 11:31:38.139
c9e542ef-1424-47f8-a1fd-d3ea00c9cc82	China	CN	🇨🇳	2026-08-06 11:31:38.139
aef588c4-45a9-4693-aa48-73c5fd52f0fa	Colombia	CO	🇨🇴	2026-08-06 11:31:38.14
21389c3c-44e9-440e-95a6-7b0af2aa5555	Comoros	KM	🇰🇲	2026-08-06 11:31:38.141
6790ea72-1d6c-4cc0-9896-17279079a6ea	Congo (Brazzaville)	CG	🇨🇬	2026-08-06 11:31:38.142
c3cd67e2-dd91-447a-b252-b7fc984903a9	Congo (Kinshasa)	CD	🇨🇩	2026-08-06 11:31:38.142
670ef685-9482-43c9-884c-83e2c548490a	Costa Rica	CR	🇨🇷	2026-08-06 11:31:38.143
bf16f146-78fe-416b-8a1d-bbca178c3606	Croatia	HR	🇭🇷	2026-08-06 11:31:38.144
af55cf23-7ff3-44cc-a4f0-6ab1d77355a2	Cuba	CU	🇨🇺	2026-08-06 11:31:38.144
cc3ba936-c2af-49b3-952b-801d4e2912d9	Cyprus	CY	🇨🇾	2026-08-06 11:31:38.145
438763d4-49b3-4d52-85c2-59b8cd81d1e3	Czech Republic	CZ	🇨🇿	2026-08-06 11:31:38.146
72b265fa-1424-4321-9c6a-54381f487357	Denmark	DK	🇩🇰	2026-08-06 11:31:38.147
3a6c7486-3b8c-4d20-bd25-921f3ce9f228	Djibouti	DJ	🇩🇯	2026-08-06 11:31:38.148
c0a1182a-7b0a-4aed-b1a6-101a86a5d679	Dominica	DM	🇩🇲	2026-08-06 11:31:38.148
f44a41de-a0d2-4989-8863-df645a065974	Dominican Republic	DO	🇩🇴	2026-08-06 11:31:38.149
9aa46e0d-759c-4661-b653-7f33b3c950b8	Ecuador	EC	🇪🇨	2026-08-06 11:31:38.15
6d16f90a-3e00-4e4c-b808-693e35f6b53c	Egypt	EG	🇪🇬	2026-08-06 11:31:38.151
719c2294-004b-40e2-9e38-3e5535d97e59	El Salvador	SV	🇸🇻	2026-08-06 11:31:38.152
d0e3d5e9-3066-4d31-a3a9-d32dc3532c78	Equatorial Guinea	GQ	🇬🇶	2026-08-06 11:31:38.152
f4da8654-1278-4bfa-8fbc-c2fb09f73067	Eritrea	ER	🇪🇷	2026-08-06 11:31:38.153
dcc80482-43f3-488f-95d2-91f4df943c37	Estonia	EE	🇪🇪	2026-08-06 11:31:38.153
0c61bae8-d3ef-4320-ac07-e7aa5aa614c2	Eswatini	SZ	🇸🇿	2026-08-06 11:31:38.154
94bb9d8d-6c92-407f-bbb2-0242ef83176e	Ethiopia	ET	🇪🇹	2026-08-06 11:31:38.155
144ac04e-28f8-4ce0-b75f-2bb3d40be33e	Fiji	FJ	🇫🇯	2026-08-06 11:31:38.155
ed38affd-6a9a-43a1-b11b-106c4460e25d	Finland	FI	🇫🇮	2026-08-06 11:31:38.156
13ad41f5-e6da-4b06-be5b-70ea35419116	France	FR	🇫🇷	2026-08-06 11:31:38.157
150fdd48-5d24-4607-8da4-0f751b87c98d	Gabon	GA	🇬🇦	2026-08-06 11:31:38.158
a5de960c-8ea1-4c80-84d5-c6aae44a79fd	Gambia	GM	🇬🇲	2026-08-06 11:31:38.158
886029ff-58b5-4b78-ba80-480c05b284bd	Georgia	GE	🇬🇪	2026-08-06 11:31:38.159
1ab2025e-3eba-4998-a98d-a55ab0580f53	Germany	DE	🇩🇪	2026-08-06 11:31:38.16
704ca989-39a4-4234-95dc-ff8f7572b86b	Ghana	GH	🇬🇭	2026-08-06 11:31:38.16
fa48eeaa-4aef-4336-8fb8-61672808b559	Greece	GR	🇬🇷	2026-08-06 11:31:38.161
1e11a45f-c672-4968-91c2-163166ef8782	Grenada	GD	🇬🇩	2026-08-06 11:31:38.162
0d120dc8-e600-4c5d-9738-3582b1f37f71	Guatemala	GT	🇬🇹	2026-08-06 11:31:38.162
89ad844a-9db1-4b5d-8173-df54c2b0a55c	Guinea	GN	🇬🇳	2026-08-06 11:31:38.163
be25c1ea-ccf3-4577-abc4-a5b595a1caac	Guinea-Bissau	GW	🇬🇼	2026-08-06 11:31:38.164
45584ec1-321c-4bf9-9213-a7ba00578cd4	Guyana	GY	🇬🇾	2026-08-06 11:31:38.165
0f9d7fce-de0b-46ef-b514-e8925bdd5e76	Haiti	HT	🇭🇹	2026-08-06 11:31:38.165
94d453ae-5faa-4132-904d-00fd18de3070	Honduras	HN	🇭🇳	2026-08-06 11:31:38.166
013c3da5-5890-430e-9c5e-1220e7ff02d6	Hungary	HU	🇭🇺	2026-08-06 11:31:38.167
3bbbb3a5-c522-40bd-95e7-ca3ffb6f7bc2	Iceland	IS	🇮🇸	2026-08-06 11:31:38.167
ce5e3907-088a-47dc-96dc-c0f97a3a1558	India	IN	🇮🇳	2026-08-06 11:31:38.168
09318c9c-f62e-47c7-9353-9e3024ee2d6e	Indonesia	ID	🇮🇩	2026-08-06 11:31:38.168
782326a4-a5b3-4583-9ba7-e30ca4013188	Iran	IR	🇮🇷	2026-08-06 11:31:38.169
586c611a-06a5-41da-b686-a3b82e814eb3	Iraq	IQ	🇮🇶	2026-08-06 11:31:38.17
c4b23fd9-b4c2-41e8-bc20-120f914ad75e	Ireland	IE	🇮🇪	2026-08-06 11:31:38.17
1a29ae89-53bf-4fb8-923f-216b49e38450	Israel	IL	🇮🇱	2026-08-06 11:31:38.171
8bf3be6b-ab88-441f-afbc-9a5d374a881b	Italy	IT	🇮🇹	2026-08-06 11:31:38.171
981eeca9-9a08-452a-935e-98725568aa34	Ivory Coast	CI	🇨🇮	2026-08-06 11:31:38.172
0c1754e7-9bc5-4f26-b858-de6dd52466c8	Jamaica	JM	🇯🇲	2026-08-06 11:31:38.173
17dc0eb6-981f-48d2-8ea0-ac59d9069902	Japan	JP	🇯🇵	2026-08-06 11:31:38.174
dd2a91e5-14ea-4552-a802-cbe356da8a7c	Jordan	JO	🇯🇴	2026-08-06 11:31:38.175
377cea37-1a6c-4081-9e44-84581b5e0319	Kazakhstan	KZ	🇰🇿	2026-08-06 11:31:38.175
175a3ae2-4901-4374-912c-bd163058ed0d	Kenya	KE	🇰🇪	2026-08-06 11:31:38.176
f03af615-9a5a-4afa-8a9f-b2d0d4a5dc29	Kiribati	KI	🇰🇮	2026-08-06 11:31:38.176
b9283d57-3813-46a6-8ae5-abbf594e4c0b	North Korea	KP	🇰🇵	2026-08-06 11:31:38.177
5e46eb43-614e-4bb0-94a0-f0193090ee06	South Korea	KR	🇰🇷	2026-08-06 11:31:38.178
c656903c-8c02-4bb5-8bbf-c3ce65fe6d70	Kuwait	KW	🇰🇼	2026-08-06 11:31:38.178
e5cb8cb2-63fd-4dbe-8c4e-14c1e8698cc6	Kyrgyzstan	KG	🇰🇬	2026-08-06 11:31:38.179
ea27bcbf-15d0-4a16-aad2-63430aee0cfe	Laos	LA	🇱🇦	2026-08-06 11:31:38.18
bf0ea250-a34e-4d63-be8b-ca0ecab9c5e7	Latvia	LV	🇱🇻	2026-08-06 11:31:38.181
5f624e50-ce56-4c9d-a309-ba5db52838fd	Lebanon	LB	🇱🇧	2026-08-06 11:31:38.182
375176f5-06d0-4eb8-aeea-55dba902ab22	Lesotho	LS	🇱🇸	2026-08-06 11:31:38.182
4c74049d-bf04-4e55-a755-eabb117498ce	Liberia	LR	🇱🇷	2026-08-06 11:31:38.183
394b9c77-1c90-4bc0-ba97-536f525bfe3c	Libya	LY	🇱🇾	2026-08-06 11:31:38.184
1b804f97-af04-402b-9991-f3d48610b214	Liechtenstein	LI	🇱🇮	2026-08-06 11:31:38.184
e3d5f469-ae66-47a0-8ed8-34ae448360e2	Lithuania	LT	🇱🇹	2026-08-06 11:31:38.185
5db341f2-2baa-4d0f-af3b-575917fc5861	Luxembourg	LU	🇱🇺	2026-08-06 11:31:38.186
c271f5b9-93c5-4350-8dc8-56491818683b	Madagascar	MG	🇲🇬	2026-08-06 11:31:38.187
760824e8-54a3-4e81-a040-ea8e56374749	Malawi	MW	🇲🇼	2026-08-06 11:31:38.187
0529708b-39e5-4cdf-959f-34b310cd37fc	Malaysia	MY	🇲🇾	2026-08-06 11:31:38.188
c2a53ed2-0fbf-4ee9-9eac-f5d6dc981984	Maldives	MV	🇲🇻	2026-08-06 11:31:38.188
bf76a2f5-02dc-403b-9418-33b56bf2d7e3	Mali	ML	🇲🇱	2026-08-06 11:31:38.189
2f846b30-f710-46aa-871a-406e9c629964	Malta	MT	🇲🇹	2026-08-06 11:31:38.19
f045bee1-9981-4897-9b2a-924841544975	Marshall Islands	MH	🇲🇭	2026-08-06 11:31:38.19
cf152bab-d35c-4a2f-807d-69619c2e8e6c	Mauritania	MR	🇲🇷	2026-08-06 11:31:38.191
9117fa3d-4f65-4c5f-80aa-2fb3e0d3c042	Mauritius	MU	🇲🇺	2026-08-06 11:31:38.192
e0cfedef-013e-481b-bc74-40e51ca99248	Mexico	MX	🇲🇽	2026-08-06 11:31:38.192
03b6b597-c066-4ce9-8922-c2f6570ad93d	Micronesia	FM	🇫🇲	2026-08-06 11:31:38.193
0fa90387-ccf9-46ad-8a68-257342fd89f5	Moldova	MD	🇲🇩	2026-08-06 11:31:38.193
58ede661-cde8-4f12-87f9-6ac3945ce3dc	Monaco	MC	🇲🇨	2026-08-06 11:31:38.194
1c75b62f-4c6e-479d-a9eb-6b9d2b138e4f	Mongolia	MN	🇲🇳	2026-08-06 11:31:38.194
ef69729d-d0ad-451d-b0e5-b7b07810c79e	Montenegro	ME	🇲🇪	2026-08-06 11:31:38.195
6aa17c15-21f1-4e12-9840-6fd87d3f9fd5	Morocco	MA	🇲🇦	2026-08-06 11:31:38.196
0a0c1515-a041-4ad7-ab9a-04b6771a7146	Mozambique	MZ	🇲🇿	2026-08-06 11:31:38.196
f910b29f-1a09-41a3-9662-b07333a0ae86	Myanmar	MM	🇲🇲	2026-08-06 11:31:38.197
e0f35531-7456-4bca-b8f0-4c9cc66e02e0	Namibia	NA	🇳🇦	2026-08-06 11:31:38.198
d0028bc7-2f77-43f7-a2e1-d4ac7045a737	Nauru	NR	🇳🇷	2026-08-06 11:31:38.198
fae1fa3c-9e81-4467-aba3-beb7d894b460	Nepal	NP	🇳🇵	2026-08-06 11:31:38.199
eec904c5-1e97-4c40-b883-38c2f7c3040f	Netherlands	NL	🇳🇱	2026-08-06 11:31:38.2
6d463e6c-97df-4e71-bad5-62fdb2a455f4	New Zealand	NZ	🇳🇿	2026-08-06 11:31:38.2
87073d30-c55d-4106-8288-8efcdd1dc3e4	Nicaragua	NI	🇳🇮	2026-08-06 11:31:38.201
245e8d24-ad12-4eda-8230-ec1cb40f5055	Niger	NE	🇳🇪	2026-08-06 11:31:38.201
bc31b369-0c13-411d-b4df-b2ec92fe64d6	Nigeria	NG	🇳🇬	2026-08-06 11:31:38.202
b20331c0-acf9-4ed5-b7f0-5c9e897b4c81	North Macedonia	MK	🇲🇰	2026-08-06 11:31:38.203
b1405a9e-2248-4e91-918a-6b754d18daf7	Norway	NO	🇳🇴	2026-08-06 11:31:38.203
8bd99421-c199-454e-9083-0b17d238550e	Oman	OM	🇴🇲	2026-08-06 11:31:38.204
23bad546-f79a-46df-8e42-b73a9e09d2df	Pakistan	PK	🇵🇰	2026-08-06 11:31:38.204
066c5d1b-d59c-4af6-b3f7-b82ff66b8bc8	Palau	PW	🇵🇼	2026-08-06 11:31:38.205
377d1d54-2d42-4e18-bf68-03433f962d61	Palestine	PS	🇵🇸	2026-08-06 11:31:38.206
cea1452f-03b2-4db8-8ec5-d52601eaf0f9	Panama	PA	🇵🇦	2026-08-06 11:31:38.206
036a11ff-c46f-420f-8adc-88024359b5f8	Papua New Guinea	PG	🇵🇬	2026-08-06 11:31:38.207
20ea9c14-42a7-44d2-981c-1ca58c3aebc7	Paraguay	PY	🇵🇾	2026-08-06 11:31:38.207
ee7eb609-ca28-40d8-951e-ce90fe093d3d	Peru	PE	🇵🇪	2026-08-06 11:31:38.208
6ee76fd6-75b5-4b5c-8f92-6b395f1bda6f	Philippines	PH	🇵🇭	2026-08-06 11:31:38.209
a853efd5-a7f0-443b-812b-807450e9ab03	Poland	PL	🇵🇱	2026-08-06 11:31:38.209
8ba22d75-845f-4346-bba6-bb9341ec0fb1	Portugal	PT	🇵🇹	2026-08-06 11:31:38.21
a784ddaf-bdf9-4f1e-addd-47ff0d52b60e	Qatar	QA	🇶🇦	2026-08-06 11:31:38.21
84e13e55-eba8-4350-a6b9-947794373e4f	Romania	RO	🇷🇴	2026-08-06 11:31:38.211
fbd9697c-9f05-4e42-be5c-c42b6df10c02	Russia	RU	🇷🇺	2026-08-06 11:31:38.212
f332571c-1946-4ae2-9aa6-e3e46ccc827e	Rwanda	RW	🇷🇼	2026-08-06 11:31:38.213
4d979b8f-9694-41d2-b185-3671b9407e3b	Saint Kitts and Nevis	KN	🇰🇳	2026-08-06 11:31:38.214
c7a3b1b7-a579-4def-8e86-412177dab8c0	Saint Lucia	LC	🇱🇨	2026-08-06 11:31:38.214
5a622233-32db-4f6b-ba3e-bfae24469d28	Saint Vincent and the Grenadines	VC	🇻🇨	2026-08-06 11:31:38.215
9d21d55b-7f76-4a4b-989a-798be859cc57	Samoa	WS	🇼🇸	2026-08-06 11:31:38.216
29decdcd-63dc-4e15-911d-6acbf115928c	San Marino	SM	🇸🇲	2026-08-06 11:31:38.216
173aef2e-bb44-43dd-869b-ef987f09c610	Sao Tome and Principe	ST	🇸🇹	2026-08-06 11:31:38.217
ee97ce08-1c74-4449-bebb-333a38a99e15	Saudi Arabia	SA	🇸🇦	2026-08-06 11:31:38.218
e8c5cf88-0d97-4069-9f14-e7b2f31af277	Senegal	SN	🇸🇳	2026-08-06 11:31:38.218
e010361d-5409-4969-aeda-d0d64a256d79	Serbia	RS	🇷🇸	2026-08-06 11:31:38.219
15992cfa-e7c1-4d4c-8115-b16436466641	Seychelles	SC	🇸🇨	2026-08-06 11:31:38.22
a5569640-8876-4bec-b95f-07e8942fbc7e	Sierra Leone	SL	🇸🇱	2026-08-06 11:31:38.22
0c37d8a6-0290-45d8-8d14-54350efab602	Singapore	SG	🇸🇬	2026-08-06 11:31:38.221
1ef1bbfb-1c22-4d91-9d69-eb2b84118d30	Slovakia	SK	🇸🇰	2026-08-06 11:31:38.222
50d63248-4685-452d-b098-208b9189ac80	Slovenia	SI	🇸🇮	2026-08-06 11:31:38.223
e5c0152c-be62-4b30-bdab-6916dcf614da	Solomon Islands	SB	🇸🇧	2026-08-06 11:31:38.223
e56950ec-f847-4f32-aec7-7571f2c1b1b3	Somalia	SO	🇸🇴	2026-08-06 11:31:38.224
2498acd8-6561-4c6f-b734-60dcf0cc0254	South Africa	ZA	🇿🇦	2026-08-06 11:31:38.225
2705a0f8-4d52-4584-940e-19f71663d24b	South Sudan	SS	🇸🇸	2026-08-06 11:31:38.225
8ff32dae-9855-43d5-acc4-48fe3be099c6	Spain	ES	🇪🇸	2026-08-06 11:31:38.226
3792fca1-d080-4eab-a1b3-4ce1f2863917	Sri Lanka	LK	🇱🇰	2026-08-06 11:31:38.227
b1ee1c40-6772-4234-8069-109e72c16929	Sudan	SD	🇸🇩	2026-08-06 11:31:38.228
a73dd1b0-ff24-4917-83b2-6f5ed8c610f8	Suriname	SR	🇸🇷	2026-08-06 11:31:38.228
866013f8-7d85-47ea-a004-849c11b6d92e	Sweden	SE	🇸🇪	2026-08-06 11:31:38.232
170a90f3-b57e-4895-8313-524787cb897b	Switzerland	CH	🇨🇭	2026-08-06 11:31:38.233
a104e9e1-ef02-4ede-835e-2dbdb99e5cef	Syria	SY	🇸🇾	2026-08-06 11:31:38.235
56c26970-db98-4b8b-b8bc-5b43242093a1	Tajikistan	TJ	🇹🇯	2026-08-06 11:31:38.235
0f8ed418-9821-467b-877a-81bc9656a180	Tanzania	TZ	🇹🇿	2026-08-06 11:31:38.236
023f356e-bccd-4bff-93b1-fda2893deca5	Thailand	TH	🇹🇭	2026-08-06 11:31:38.237
190c648a-fce2-403e-9423-8537fa605bdf	Timor-Leste	TL	🇹🇱	2026-08-06 11:31:38.238
c68a3e2d-4a5a-4509-891b-a95c7a190ca6	Togo	TG	🇹🇬	2026-08-06 11:31:38.239
cc22823d-5d2d-41a4-9a3d-22a4c892fa5c	Tonga	TO	🇹🇴	2026-08-06 11:31:38.24
37426786-692d-46f0-805b-9663732c071d	Trinidad and Tobago	TT	🇹🇹	2026-08-06 11:31:38.24
be9275dc-0979-4d41-925d-71bceeeab155	Tunisia	TN	🇹🇳	2026-08-06 11:31:38.241
f0424fb9-c307-479b-880d-becb8de3c485	Turkey	TR	🇹🇷	2026-08-06 11:31:38.242
8e93bb77-4711-4acc-9145-166a51852b59	Turkmenistan	TM	🇹🇲	2026-08-06 11:31:38.242
d20751e1-b561-4885-8397-5542424eb394	Tuvalu	TV	🇹🇻	2026-08-06 11:31:38.243
9ee912f4-806f-42d2-bd8b-f3b610d3d550	Uganda	UG	🇺🇬	2026-08-06 11:31:38.243
c12f811b-a9e1-4bcb-be83-0a9ae28ae809	Ukraine	UA	🇺🇦	2026-08-06 11:31:38.244
c02a0199-0614-47db-b860-22f36746110b	United Arab Emirates	AE	🇦🇪	2026-08-06 11:31:38.244
ba6420a3-b3a9-4e52-a44b-edced035691a	United Kingdom	GB	🇬🇧	2026-08-06 11:31:38.245
9b1d5a6d-5927-4835-a624-e250aee92f6e	United States	US	🇺🇸	2026-08-06 11:31:38.246
04e18541-d67f-4110-bbb4-a68fce8f19a9	Uruguay	UY	🇺🇾	2026-08-06 11:31:38.246
620e0cb1-bcc3-4504-9e96-132994799ca5	Uzbekistan	UZ	🇺🇿	2026-08-06 11:31:38.247
ab8690f6-fcb2-43c6-8d5f-7b37d6d5a82f	Vanuatu	VU	🇻🇺	2026-08-06 11:31:38.248
649a86ca-0e80-4612-bf85-94909f1d0a38	Vatican City	VA	🇻🇦	2026-08-06 11:31:38.249
0337bd38-acc0-4c8e-8c8c-e6084bb233c7	Venezuela	VE	🇻🇪	2026-08-06 11:31:38.25
926f3f08-152d-45b6-bbc3-72551ee8d7ea	Vietnam	VN	🇻🇳	2026-08-06 11:31:38.25
587c53ae-8dad-4626-80ea-059d39b41607	Yemen	YE	🇾🇪	2026-08-06 11:31:38.251
1fc18a45-9abf-4851-8562-30d44cbcd401	Zambia	ZM	🇿🇲	2026-08-06 11:31:38.251
4fa8d3e7-85fe-4018-9156-d464b600fe26	Zimbabwe	ZW	🇿🇼	2026-08-06 11:31:38.252
\.


--
-- Data for Name: Course; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public."Course" (id, "collegeId", name, degree, stream, "durationYears", "totalSeats", "annualFees", "feeCurrency", mode, eligibility, "entranceExams", "languageRequirement", "placementRate", "avgSalary", "highestSalary", "salaryCurrency", "scholarshipAvailable", "applicationDeadline", "startDate", "isActive", "createdAt", "updatedAt", "isDummy") FROM stdin;
93c75de5-4c95-49ff-b5ec-bdb45ab8fa19	12b143ac-4be0-4235-af89-2c35fa316335	M.Sc. in Computer Science	MASTER	INFORMATION_TECHNOLOGY	2	\N	14500.00	EUR	FULL_TIME	B.Sc. in CS + IELTS 6.5+	{"IELTS Academic"}	\N	97	56000.00	120000.00	INR	t	\N	\N	t	2026-08-06 11:31:38.312	2026-08-06 11:31:38.312	f
13d6d406-fb29-41f7-a08c-1b22cf8b273b	9a5846c1-aa46-4003-befe-670e3570d74c	M.Sc. in Software Engineering of Distributed Systems	MASTER	ENGINEERING	2	\N	310000.00	SEK	FULL_TIME	B.Sc in CS or EE + TOEFL	{"TOEFL iBT"}	\N	98	480000.00	950000.00	INR	t	\N	\N	t	2026-08-06 11:31:38.328	2026-08-06 11:31:38.328	f
7419b8bd-d924-4231-aebd-b75a1c740a44	2d9da9c1-435e-4b97-b567-c3668d49eb5c	Bachelor of Computing in Computer Science	BACHELOR	INFORMATION_TECHNOLOGY	4	\N	38000.00	SGD	FULL_TIME	A-Levels / High School 90%+	{"NTU Entrance Exam"}	\N	98	72000.00	180000.00	INR	t	\N	\N	t	2026-08-06 11:31:38.334	2026-08-06 11:31:38.334	f
c4d6606d-8074-4535-b2ea-39ac28e484fc	34b38164-4039-46b6-a602-8a959394735e	Master's in Data Science	MASTER	INFORMATION_TECHNOLOGY	2	\N	15000.00	EUR	FULL_TIME	B.Sc in CS or Mathematics + IELTS	{"IELTS Academic"}	\N	94	52000.00	110000.00	INR	t	\N	\N	t	2026-08-06 11:31:38.337	2026-08-06 11:31:38.337	f
61a56f10-a378-48e0-a233-20831ddb33fd	c3652a89-19b7-438c-8751-86285a87e20a	B.S. in Electrical and Computer Engineering	BACHELOR	ENGINEERING	4	\N	6000000.00	KRW	FULL_TIME	High School Diploma + CSAT/TOEFL	{"CSAT / Suneung"}	\N	96	55000000.00	120000000.00	INR	t	\N	\N	t	2026-08-06 11:31:38.34	2026-08-06 11:31:38.34	f
da6977f3-e229-4967-ae58-eb78563a577a	639f69c0-973d-4582-8d30-f8aaccf685cf	International Master of Science in Information Technology	MASTER	INFORMATION_TECHNOLOGY	2	\N	535800.00	JPY	FULL_TIME	B.S. degree + EJU/GRE	{EJU,GRE}	\N	97	6500000.00	15000000.00	INR	t	\N	\N	t	2026-08-06 11:31:38.344	2026-08-06 11:31:38.344	f
da352b08-d1fa-422b-b8fd-18a6ca8559c6	dd641c77-e155-42ff-834e-f7896b6a472e	Master of Science in Robotics, Systems and Control	MASTER	ENGINEERING	2	\N	1500.00	CHF	FULL_TIME	B.Sc in Engineering + GRE	{GRE,IELTS}	\N	98	95000.00	210000.00	INR	t	\N	\N	t	2026-08-06 11:31:38.348	2026-08-06 11:31:38.348	f
3d7648eb-0aa6-4102-b3f0-25fc3327f38c	a0b96efa-c8e0-42f4-9189-7090c8b819e7	B.Tech Computer Science & Engineering	BACHELOR	ENGINEERING	4	\N	220000.00	INR	FULL_TIME	12th PCM + JEE Advanced qualified	{"JEE Advanced"}	\N	98	2400000.00	12000000.00	INR	t	\N	\N	t	2026-08-06 11:31:38.351	2026-08-06 11:31:38.351	f
83867ba7-0869-4ff0-b315-74fd0968407b	a0b96efa-c8e0-42f4-9189-7090c8b819e7	M.Tech Artificial Intelligence	MASTER	INFORMATION_TECHNOLOGY	2	\N	180000.00	INR	FULL_TIME	B.Tech in CS/IT + GATE score	{GATE}	\N	95	2100000.00	8500000.00	INR	t	\N	\N	t	2026-08-06 11:31:38.351	2026-08-06 11:31:38.351	f
1db6d52a-4423-4bf1-ab26-91cc3666e9ba	2f5e7ace-7642-4ac0-af4b-61ba7ac5079f	Bachelor of Arts in Economics	BACHELOR	COMMERCE	4	\N	54000.00	USD	FULL_TIME	High School Diploma + SAT/ACT + Essays	{SAT,IELTS}	\N	96	95000.00	250000.00	INR	t	\N	\N	t	2026-08-06 11:31:38.354	2026-08-06 11:31:38.354	f
c4d84142-1be2-48bc-a053-1d176b3e2da0	2f5e7ace-7642-4ac0-af4b-61ba7ac5079f	Master of Business Administration (MBA)	MASTER	MANAGEMENT	2	\N	73440.00	USD	FULL_TIME	Bachelor's degree + GMAT/GRE + Work Experience	{GRE,IELTS}	\N	99	175000.00	450000.00	INR	t	\N	\N	t	2026-08-06 11:31:38.354	2026-08-06 11:31:38.354	f
b529d09f-3df6-4e75-811b-c7083cf70ec6	d59edf10-b2b0-4438-980b-75716710a41e	BEng Biomedical Engineering	BACHELOR	ENGINEERING	3	\N	36500.00	GBP	FULL_TIME	A-Levels AAA or equivalent + IELTS 7.0	{IELTS}	\N	94	45000.00	95000.00	INR	t	\N	\N	t	2026-08-06 11:31:38.358	2026-08-06 11:31:38.358	f
63d3a427-546e-4ddc-af9d-ba6db81e3cb0	d59edf10-b2b0-4438-980b-75716710a41e	MSc Innovation, Entrepreneurship & Management	MASTER	MANAGEMENT	1	\N	39500.00	GBP	FULL_TIME	Undergraduate degree 2:1 honours	{IELTS}	\N	96	55000.00	120000.00	INR	t	\N	\N	t	2026-08-06 11:31:38.358	2026-08-06 11:31:38.358	f
2d6f73be-af6d-4080-9727-2a38775962e9	4c014732-21c1-45e7-9c9c-707502013ff5	B.Tech Electrical Engineering	BACHELOR	ENGINEERING	4	\N	225000.00	INR	FULL_TIME	12th PCM + JEE Advanced	{"JEE Advanced"}	\N	97	2200000.00	11000000.00	INR	t	\N	\N	t	2026-08-06 11:31:38.362	2026-08-06 11:31:38.362	f
5e56c8ba-6836-481f-ba07-d55b31d616f1	15f78578-e62a-4d51-9488-5b6228412046	Bachelor of Science (Research)	BACHELOR	SCIENCE	4	\N	35000.00	INR	FULL_TIME	12th PCM/PCB + JEE/NEET	{"JEE Advanced","NEET UG"}	\N	92	1800000.00	6000000.00	INR	t	\N	\N	t	2026-08-06 11:31:38.366	2026-08-06 11:31:38.366	f
c8a61b58-e534-4f93-a0dc-c707fc672904	b01348a7-5eeb-43cc-9c43-1bfb60496d94	Bachelor of Commerce	BACHELOR	COMMERCE	3	\N	45000.00	AUD	FULL_TIME	High School Diploma + IELTS 6.5	{IELTS}	\N	95	75000.00	160000.00	INR	t	\N	\N	t	2026-08-06 11:31:38.368	2026-08-06 11:31:38.368	f
e6114d9a-32dc-4960-bbde-b45408aeb73e	c213eba7-4050-4978-9c41-aa8545abfc25	Honours Bachelor of Science in Computer Science	BACHELOR	INFORMATION_TECHNOLOGY	4	\N	58000.00	CAD	FULL_TIME	High School Senior Math + IELTS 7.0	{IELTS}	\N	98	90000.00	210000.00	INR	t	\N	\N	t	2026-08-06 11:31:38.372	2026-08-06 11:31:38.372	f
31d66cd4-5ede-4a23-af0a-9abebbe9f6b7	106a0f86-be62-4817-bf2c-766a183d05f2	MSc Robotics, Cognition, Intelligence	MASTER	ENGINEERING	2	\N	6000.00	EUR	FULL_TIME	B.Sc in Engineering/CS + IELTS/German	{IELTS}	\N	97	65000.00	140000.00	INR	t	\N	\N	t	2026-08-06 11:31:38.375	2026-08-06 11:31:38.375	f
2676cc24-6fe8-4b0e-94ce-8368ec11ebff	17af67ea-85aa-42e2-b047-123ddb623850	B.Tech in Artificial Intelligence & Robotics	BACHELOR	ENGINEERING	4	120	240000.00	INR	FULL_TIME	10+2 with Physics, Mathematics, and Computer Science (Min 75% aggregate)	{"JEE Main",KCET}	\N	94.5	1250000.00	3800000.00	INR	t	\N	\N	t	2026-11-07 10:29:40.001	2026-11-07 10:29:40.001	t
8a5b1fda-c2d8-425e-8b2e-57b1b015477c	17af67ea-85aa-42e2-b047-123ddb623850	M.Tech in Quantum Computing & Cyber Systems	MASTER	INFORMATION_TECHNOLOGY	2	40	180000.00	INR	FULL_TIME	B.E./B.Tech in CS/IT/ECE with valid GATE score	{GATE}	\N	98	1800000.00	4500000.00	INR	t	\N	\N	t	2026-11-07 10:29:39.999	2026-11-07 10:29:39.999	t
864ff577-bbee-4e4a-8778-7ba2859cdd64	cc89d0d9-fdae-43c3-ad29-f0e9bca856d6	Global Executive MBA in Strategic Leadership	MASTER	MANAGEMENT	2	60	850000.00	INR	HYBRID	Bachelor's degree with 3+ years managerial work experience	{CAT,GMAT}	\N	91	2200000.00	5200000.00	INR	t	\N	\N	t	2026-11-07 10:29:39.999	2026-11-07 10:29:39.999	t
\.


--
-- Data for Name: EntranceExam; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public."EntranceExam" (id, name, "fullName", "countryId", stream, degree, description, "conductedBy", frequency, website, "cutoffScore", "acceptedCutoffs", "registrationDate", "examDate", "isFeatured", "createdAt", "isDummy") FROM stdin;
675b4ebd-8232-403f-a855-8a02f05abc74	JEE Advanced	Joint Entrance Examination Advanced	ce5e3907-088a-47dc-96dc-c0f97a3a1558	ENGINEERING	\N	\N	IITs (Rotational)	Annual (May)	https://jeeadv.ac.in	AIR 1 - 15,000 Rank (Qualifying Marks: 120-180 / 360)	IIT Bombay CS: AIR 1-65 | IIT Delhi EE: AIR 50-400 | IIT Madras Mech: AIR 300-1200	\N	\N	t	2026-08-06 11:31:38.271	f
95e8c0f0-4b9b-4f00-b44c-3d772bffb6b4	NEET UG	National Eligibility cum Entrance Test	ce5e3907-088a-47dc-96dc-c0f97a3a1558	MEDICAL	\N	\N	National Testing Agency (NTA)	Annual (May)	https://neet.nta.nic.in	650 - 720 / 720 Marks (99.2+ Percentile for Govt Seats)	AIIMS New Delhi: 705+ Marks | Maulana Azad Medical College: 690+ Marks | KGMU Lucknow: 665+ Marks	\N	\N	t	2026-08-06 11:31:38.275	f
cfe9427d-7460-4263-9dbb-c275249828c0	CAT	Common Admission Test	ce5e3907-088a-47dc-96dc-c0f97a3a1558	MANAGEMENT	\N	\N	Indian Institutes of Management (IIMs)	Annual (November)	https://iimcat.ac.in	95.0 - 99.8 Percentile	IIM Ahmedabad: 99.5+ Percentile | IIM Bangalore: 99.0+ Percentile | IIM Calcutta: 99.2+ Percentile	\N	\N	t	2026-08-06 11:31:38.276	f
7053a0f0-327c-4c7f-8882-16c45a93a5a4	GATE	Graduate Aptitude Test in Engineering	ce5e3907-088a-47dc-96dc-c0f97a3a1558	ENGINEERING	\N	\N	IITs & IISc	Annual (February)	https://gate2025.iitr.ac.in	650 - 850 / 1000 GATE Score	IIT Bombay M.Tech AI: 780+ Score | IISc M.Tech CS: 800+ Score | IIT Madras M.Tech: 720+ Score	\N	\N	t	2026-08-06 11:31:38.277	f
2c0178de-831f-45b0-a7da-1b8462e2f03e	CLAT	Common Law Admission Test	ce5e3907-088a-47dc-96dc-c0f97a3a1558	LAW	\N	\N	Consortium of NLUs	Annual (December)	https://consortiumofnlus.ac.in	AIR 1 - 2,500 Rank (Score: 85 - 110 / 120)	NLSIU Bengaluru: AIR 1-100 | NALSAR Hyderabad: AIR 101-250 | WBNUJS Kolkata: AIR 251-450	\N	\N	t	2026-08-06 11:31:38.278	f
2e7855b3-964d-4999-bbdb-851cd6b64a19	SAT	Scholastic Assessment Test	9b1d5a6d-5927-4835-a624-e250aee92f6e	OTHER	\N	\N	College Board (USA)	7 times a year	https://satsuite.collegeboard.org	1450 - 1580 / 1600 Score	Harvard University: 1540-1580 | Stanford University: 1520-1570 | MIT: 1550-1580 | Yale: 1510-1570	\N	\N	t	2026-08-06 11:31:38.278	f
98e379f6-16e3-493b-afb7-a96dfcc3b139	GRE	Graduate Record Examinations	9b1d5a6d-5927-4835-a624-e250aee92f6e	SCIENCE	\N	\N	Educational Testing Service (ETS)	Year-Round	https://ets.org/gre	320 - 335 / 340 (Quant: 165+, Verbal: 155+)	Stanford CS: 328+ | Carnegie Mellon Robotics: 325+ | UC Berkeley EECS: 324+ | Harvard MS: 322+	\N	\N	t	2026-08-06 11:31:38.28	f
d889de58-1e1e-4239-9ebe-2fbe2acbcc00	GMAT	Graduate Management Admission Test	9b1d5a6d-5927-4835-a624-e250aee92f6e	MANAGEMENT	\N	\N	GMAC (USA)	Year-Round	https://mba.com	700 - 760 / 800 Score	Harvard Business School: 730+ | Stanford GSB: 738+ | Wharton UPenn: 733+ | INSEAD: 710+	\N	\N	t	2026-08-06 11:31:38.281	f
52660788-9b47-4543-acd9-13c4c9c361a0	MCAT	Medical College Admission Test	9b1d5a6d-5927-4835-a624-e250aee92f6e	MEDICAL	\N	\N	AAMC (USA & Canada)	Multiple times per year	https://aamc.org/mcat	512 - 523 / 528 Score (Percentile 85+)	Johns Hopkins Medicine: 521+ | Harvard Medical: 520+ | NYU Grossman: 522+	\N	\N	t	2026-08-06 11:31:38.283	f
fdd43c61-379d-4421-b8b1-493e67902e1d	UCAT	University Clinical Aptitude Test	ba6420a3-b3a9-4e52-a44b-edced035691a	MEDICAL	\N	\N	UCAT Consortium (UK & ANZ)	Annual (July - Sept)	https://ucat.ac.uk	2800 - 3050 / 3600 Score	Imperial College London: 2900+ | King's College London: 2850+ | Newcastle University: 2800+	\N	\N	t	2026-08-06 11:31:38.284	f
8e1133da-b718-454b-825e-648719fc2203	LNAT	National Admissions Test for Law	ba6420a3-b3a9-4e52-a44b-edced035691a	LAW	\N	\N	LNAT Consortium (UK)	Annual (Sept - Jan)	https://lnat.ac.uk	27 - 35 / 42 Score	Oxford University Law: 29+ | UCL Faculty of Laws: 28+ | LSE Law: 28+ | KCL Law: 27+	\N	\N	t	2026-08-06 11:31:38.285	f
ed5b255a-b7ac-46e4-a047-3215efcd4025	IELTS Academic	International English Language Testing System	ba6420a3-b3a9-4e52-a44b-edced035691a	OTHER	\N	\N	IDP & British Council	48 dates per year	https://ielts.org	6.5 - 7.5 Overall Band (Min 6.0 in each module)	Oxford & Cambridge: 7.5 Band | Imperial & UCL: 7.0 Band | Toronto & Melbourne: 6.5 - 7.0 Band	\N	\N	t	2026-08-06 11:31:38.285	f
ad23019f-0c45-46be-8f8c-56c4f698881b	ATAR	Australian Tertiary Admission Rank	1c5f96f6-4093-4c54-ad98-73a0acedd141	OTHER	\N	\N	Tertiary Admissions Centres (Australia)	Annual (December)	https://vtac.edu.au	85.00 - 99.90 Rank	Uni of Melbourne Commerce: 93.00 | Uni of Sydney Law: 99.50 | UNSW Engineering: 90.00	\N	\N	t	2026-08-06 11:31:38.286	f
63869c86-8b16-4246-94b3-836d6bd482c4	TOEFL iBT	Test of English as a Foreign Language	6633457c-a556-4a4e-903f-c91101c44756	OTHER	\N	\N	ETS (USA / Global)	Weekly	https://ets.org/toefl	90 - 110 / 120 Score	University of Toronto: 100+ | McGill University: 90+ | UBC: 90+ | Harvard & MIT: 100+	\N	\N	t	2026-08-06 11:31:38.287	f
7334509f-c1e3-4c1f-82b5-4185b3701df7	TestAS	Test for Academic Studies (Studienkolleg & Universities)	1ab2025e-3eba-4998-a98d-a55ab0580f53	ENGINEERING	\N	\N	ITB Consulting & TestDaF Institute (Germany)	Twice a year	https://testas.de	Standard Score 100 - 120+ (Percentile 80+)	TUM Munich CS: 110+ | RWTH Aachen Engg: 105+ | Heidelberg Med Prep: 115+	\N	\N	t	2026-08-06 11:31:38.288	f
0fe59fd5-7f01-4408-acfd-dbf186bb570a	EJU	Examination for Japanese University Admission for International Students	17dc0eb6-981f-48d2-8ea0-ac59d9069902	OTHER	\N	\N	JASSO (Japan)	June & November	https://jasso.go.jp/eju	280 - 350 / 400 Score (Japanese + Math/Science)	University of Tokyo: 340+ | Kyoto University: 330+ | Waseda University: 300+	\N	\N	t	2026-08-06 11:31:38.289	f
19f04a8e-66fb-4b38-8ec1-c41579f9d905	NTU Entrance Exam	Nanyang Technological University Entrance Examination (UEE)	0c37d8a6-0290-45d8-8d14-54350efab602	ENGINEERING	\N	\N	NTU Singapore	Annual (February)	https://ntu.edu.sg	85%+ Aggregate in Mathematics, Physics & English	NTU Computer Science: 90%+ | NTU Electrical Engg: 86%+ | NUS Computing: 92%+	\N	\N	t	2026-08-06 11:31:38.29	f
0102b334-6517-45b0-9017-51bec386ec4b	NCEA Level 3	National Certificate of Educational Achievement	6d463e6c-97df-4e71-bad5-62fdb2a455f4	OTHER	\N	\N	NZQA (New Zealand)	Annual (November)	https://nzqa.govt.nz	250 - 320 Rank Score	University of Auckland Engg: 280 Rank Score | Uni of Otago Health: 310 Rank Score	\N	\N	t	2026-08-06 11:31:38.291	f
68241665-d2f5-4155-b598-87243e02570d	TCF / DELF B2	Test de Connaissance du Français / DELF	13ad41f5-e6da-4b06-be5b-70ea35419116	OTHER	\N	\N	France Éducation International	Monthly	https://france-education-international.fr	B2 / C1 Proficiency Level (Score 400 - 550)	Sorbonne University: C1 Level | PSL University: B2 Level | Sciences Po: C1 Level	\N	\N	t	2026-08-06 11:31:38.292	f
0300f515-2b3d-43dc-8408-8dcaf4ca7202	Gaokao	National College Entrance Examination (NCEE)	c9e542ef-1424-47f8-a1fd-d3ea00c9cc82	OTHER	\N	\N	Ministry of Education (China)	Annual (June)	http://moe.gov.cn	600 - 690 / 750 Total Score	Tsinghua University: 685+ | Peking University: 680+ | Fudan University: 650+	\N	\N	t	2026-08-06 11:31:38.293	f
7f3b1720-41e8-40e1-ba47-9531b3afd1ba	CSAT / Suneung	College Scholastic Ability Test	5e46eb43-614e-4bb0-94a0-f0193090ee06	OTHER	\N	\N	KICE (South Korea)	Annual (November)	https://suneung.re.kr	Stanine Grade 1 (Top 4% Percentile)	Seoul National University (SNU): Grade 1 | KAIST: Grade 1 | Yonsei University: Grade 1-2	\N	\N	t	2026-08-06 11:31:38.293	f
3b410bf2-e28f-460c-9881-0f3b16f7eecf	EGE / USE	Unified State Exam (Единый государственный экзамен)	fbd9697c-9f05-4e42-be5c-c42b6df10c02	SCIENCE	\N	\N	Rosobrnadzor (Russia)	Annual (May - June)	https://ege.edu.ru	80 - 95 / 100 per Subject	Lomonosov Moscow State Univ: 88+ | Saint Petersburg State Univ: 85+ | HSE Moscow: 85+	\N	\N	t	2026-08-06 11:31:38.294	f
09041165-fc2b-4a68-b72d-edbd42dbfe7c	IMAT	International Medical Admissions Test	8bf3be6b-ab88-441f-afbc-9a5d374a881b	MEDICAL	\N	\N	Italian Ministry of University and Research (MUR)	Annual (September)	https://universitaly.it	45 - 65 / 90 Score	University of Milan Medicine: 52+ | Sapienza University of Rome: 48+ | Uni of Bologna: 49+	\N	\N	t	2026-08-06 11:31:38.295	f
735480e3-f279-4ebc-b451-962b53d43e30	Selectividad / EvAU	Evaluación de Bachillerato para el Acceso a la Universidad	8ff32dae-9855-43d5-acc4-48fe3be099c6	OTHER	\N	\N	Spanish Autonomous Communities	June & July	https://educacionyfp.gob.es	11.5 - 13.8 / 14 Cutoff Score	Universidad Complutense de Madrid: 12.8+ | Universidad Autónoma de Barcelona: 12.2+	\N	\N	t	2026-08-06 11:31:38.298	f
2154815d-b899-4cf1-abb3-4920fc5b37e1	ENEM	Exame Nacional do Ensino Médio	f6482639-740e-4888-91ed-391c26dc06b3	OTHER	\N	\N	INEP (Brazil)	Annual (November)	https://enem.inep.gov.br	720 - 810 / 1000 Average Score	University of São Paulo (USP): 780+ | UNICAMP: 750+ | UFRJ: 740+	\N	\N	t	2026-08-06 11:31:38.299	f
9a6d2280-8763-4f45-af8c-e6db26beef53	NBT	National Benchmark Tests	2498acd8-6561-4c6f-b734-60dcf0cc0254	OTHER	\N	\N	CETAP (University of Cape Town)	May - January	https://nbt.ac.za	Proficient Level (AQL 65%+, MAT 70%+)	University of Cape Town (UCT) Medicine: 80%+ | Wits University Engg: 75%+	\N	\N	t	2026-08-06 11:31:38.3	f
2bb03950-59f0-44e1-bab1-f31139f57260	EmSAT	Emirates Standardized Test	c02a0199-0614-47db-b860-22f36746110b	OTHER	\N	\N	Ministry of Education (UAE)	Year-Round	https://emsat.moe.gov.ae	English 1400+, Math 1200+, Physics 1100+	United Arab Emirates University (UAEU): 1400+ | Khalifa University: 1550+ | AUS: 1400+	\N	\N	t	2026-08-06 11:31:38.301	f
3b277c36-1733-4b2d-ae6a-3026e26e95a1	CAO Points	Central Applications Office Leaving Certificate Points	c4b23fd9-b4c2-41e8-bc20-120f914ad75e	OTHER	\N	\N	State Examinations Commission (Ireland)	Annual (June)	https://cao.ie	500 - 625 CAO Points	Trinity College Dublin CS: 555 Points | University College Dublin Medicine: 601 Points	\N	\N	t	2026-08-06 11:31:38.302	f
06188485-d901-493d-bc27-c4ff7645dd7a	MDCAT	Medical and Dental College Admission Test	23bad546-f79a-46df-8e42-b73a9e09d2df	MEDICAL	\N	\N	PMDC / Provincial Universities	Annual (September)	https://pmdc.pk	160 - 185 / 200 Marks (80%+ Aggregate)	King Edward Medical University: 91.5% Aggregate | Aga Khan University: 88% Aggregate	\N	\N	t	2026-08-06 11:31:38.303	f
b660510f-2fe8-40e1-a9fd-630357290ef2	BUET Admission Test	Bangladesh University of Engineering and Technology Entrance	8318bcb6-e369-413d-a0c1-7f69f96dba8e	ENGINEERING	\N	\N	BUET (Bangladesh)	Annual (October)	https://buet.ac.bd	Merit Rank 1 - 1,200	BUET CSE: Merit Rank 1 - 120 | BUET EEE: Merit Rank 121 - 350	\N	\N	t	2026-08-06 11:31:38.303	f
ca7ab5d1-de2e-485b-81a0-7beb51d169a0	SNBT / UTBK	Ujian Tulis Berbasis Komputer - Seleksi Nasional Berbasis Tes	09318c9c-f62e-47c7-9353-9e3024ee2d6e	OTHER	\N	\N	SNPMB (Indonesia)	Annual (May)	https://snpmb.bppp.kemdikbud.go.id	650 - 780 / 1000 Average UTBK Score	Universitas Indonesia (UI) CS: 710+ | Institut Teknologi Bandung (ITB): 690+	\N	\N	t	2026-08-06 11:31:38.304	f
0229cd0d-3a73-4a25-a5c1-994684f51417	UPCAT	University of the Philippines College Admission Test	6ee76fd6-75b5-4b5c-8f92-6b395f1bda6f	OTHER	\N	\N	University of the Philippines (UP System)	Annual (August)	https://upcat.up.edu.ph	UPG 2.100 or better (Percentile Top 5%)	UP Diliman CS & Engg: UPG 1.950+ | UP Manila Medicine: UPG 1.850+	\N	\N	t	2026-08-06 11:31:38.305	f
e6f9fde3-a4b5-4374-97dc-0a551bbdedd7	TEST-JEE-2026	Joint Entrance Examination (Sample Mock Test)	ce5e3907-088a-47dc-96dc-c0f97a3a1558	ENGINEERING	BACHELOR	National level testing mock for premier engineering institutes.	National Testing Agency (Mock)	Twice a year	https://jeemain-mock-test.ac.in	Cut-off: 92 Percentile	\N	\N	\N	t	2026-11-07 10:29:40.066	t
\.


--
-- Data for Name: Message; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public."Message" (id, "conversationId", "senderId", "receiverId", content, "isRead", "createdAt") FROM stdin;
\.


--
-- Data for Name: Notification; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public."Notification" (id, "userId", type, message, "isRead", "createdAt") FROM stdin;
\.


--
-- Data for Name: RecentlyViewed; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public."RecentlyViewed" (id, "userId", "collegeId", "viewedAt") FROM stdin;
\.


--
-- Data for Name: Review; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public."Review" (id, "reviewerId", "collegeId", "collegeProfileId", rating, comment, "createdAt") FROM stdin;
\.


--
-- Data for Name: Scholarship; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public."Scholarship" (id, name, provider, "countryId", amount, currency, deadline, eligibility, stream, degree, link, "isFeatured", "createdAt", "isDummy") FROM stdin;
71f5d68c-3feb-406c-a317-bd0531920f54	Fulbright-Nehru Master's Fellowships	USIEF	\N	45000.00	USD	\N	Indian citizens with outstanding academic records applying for Master's in USA.	\N	\N	https://usief.org.in	t	2026-08-06 11:31:38.306	f
3de514ac-2367-4678-ab20-1e572debacb1	Chevening Scholarships	UK Government	\N	35000.00	GBP	\N	Outstanding professionals from all countries pursuing 1-year Master's in UK.	\N	\N	https://chevening.org	t	2026-08-06 11:31:38.31	f
02f9dce3-d318-4364-b7cf-bd4be5984273	IIT Bombay Merit-cum-Means Scholarship	IIT Bombay	\N	100000.00	INR	\N	Undergraduate students with parental annual income under 5 Lakhs.	\N	\N	https://iitb.ac.in	t	2026-08-06 11:31:38.311	f
32806297-f622-42b1-ba59-ac3f2737105a	Global Excellence STEM Scholarship 2026 [TEST]	International Foundation for Advanced Sciences	ce5e3907-088a-47dc-96dc-c0f97a3a1558	500000.00	INR	\N	Open to undergraduate engineering & science students with 85%+ academic excellence.	ENGINEERING	BACHELOR	https://stem-scholarship-test.org	t	2026-11-07 10:29:40.066	t
\.


--
-- Data for Name: Shortlist; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public."Shortlist" (id, "userId", "collegeId", "courseId", "createdAt") FROM stdin;
\.


--
-- Data for Name: SystemSetting; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public."SystemSetting" (id, key, value, "createdAt", "updatedAt") FROM stdin;
4b9dbffa-73ab-4e41-b252-24645628b0ee	DUMMY_DATA_LAST_GENERATED	2026-11-07T10:29:39.758Z	2026-11-07 10:11:11.002	2026-11-07 10:29:40.076
bfbf2169-da9a-4956-9e74-4b4062816204	GLOBAL_DUMMY_DATA_ENABLED	true	2026-11-07 10:11:10.759	2026-11-07 13:33:22.231
\.


--
-- Data for Name: User; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public."User" (id, "customId", email, "passwordHash", "plainPassword", name, phone, city, country, role, avatar, "isEmailVerified", "isApproved", "isSuspended", "emailVerificationToken", "passwordResetToken", "passwordResetExpires", "createdAt", "updatedAt", "isDummy") FROM stdin;
e03457f4-beab-4095-92fc-c7738ef9517a	\N	admin@inkeduverse.com	$2b$10$7BTt5rvaCGlq4lCGng0p5./WjXPgV2xgn7pT781XWE9PYWpZIGCPu	password123	Super Admin	+91 98765 00001	New Delhi	India	ADMIN	\N	t	t	f	\N	\N	\N	2026-08-06 11:31:38.087	2026-11-07 09:02:30.876	f
294f90e3-c6ed-4f74-8548-f949dabfcbc7	\N	admissions@iitb.ac.in	$2b$10$7BTt5rvaCGlq4lCGng0p5./WjXPgV2xgn7pT781XWE9PYWpZIGCPu	password123	IIT Bombay Admissions	+91 98765 00002	Mumbai	India	COLLEGE_ADMIN	\N	t	t	f	\N	\N	\N	2026-08-06 11:31:38.096	2026-11-07 09:02:30.885	f
a301744a-4303-4551-a629-e05c63464a8a	\N	student@inkeduverse.com	$2b$10$7BTt5rvaCGlq4lCGng0p5./WjXPgV2xgn7pT781XWE9PYWpZIGCPu	password123	Alex Student	+91 98765 00003	Bengaluru	India	USER	\N	t	t	f	\N	\N	\N	2026-08-06 11:31:38.104	2026-11-07 09:02:30.889	f
b8045413-b9ac-4c6d-bb48-4f9edab60889	\N	advisor@inkeduverse.com	$2b$10$7BTt5rvaCGlq4lCGng0p5./WjXPgV2xgn7pT781XWE9PYWpZIGCPu	password123	Global Education Advisor	+1 (555) 234-5678	Boston	United States	AGENT	\N	t	t	f	\N	\N	\N	2026-08-06 11:31:38.106	2026-11-07 09:02:30.892	f
2b35632b-9442-4c72-8518-b4fe536f4358	\N	dummy.college.admin@ilmika-test.com	$2b$10$t/OvHd9VGHCFQ0s6S.J2J.bMAhaqAswbVB10nYdmJMSF7j9Vi9uz6	password123	Dr. Ramesh Chandra (College Admin)	+91 98765 00003	Mumbai	India	COLLEGE_ADMIN	\N	t	t	f	\N	\N	\N	2026-11-07 10:29:39.934	2026-11-07 10:29:39.934	t
ccd2ac80-b8b9-4fa2-87df-3a75b093c453	\N	dummy.student.aarav@ilmika-test.com	$2b$10$t/OvHd9VGHCFQ0s6S.J2J.bMAhaqAswbVB10nYdmJMSF7j9Vi9uz6	password123	Aarav Sharma (Test Student)	+91 98765 00001	Mumbai	India	USER	\N	t	t	f	\N	\N	\N	2026-11-07 10:29:39.933	2026-11-07 10:29:39.933	t
ca876890-bec4-4f99-bb87-bdf9a5ed3315	\N	dummy.agent.counselor@ilmika-test.com	$2b$10$t/OvHd9VGHCFQ0s6S.J2J.bMAhaqAswbVB10nYdmJMSF7j9Vi9uz6	password123	Global Admissions Advisor (Agent)	+91 98765 00004	Mumbai	India	AGENT	\N	t	t	f	\N	\N	\N	2026-11-07 10:29:39.936	2026-11-07 10:29:39.936	t
acfa2229-d0c3-459b-afaf-7dd242924d9d	\N	dummy.student.suspended@ilmika-test.com	$2b$10$t/OvHd9VGHCFQ0s6S.J2J.bMAhaqAswbVB10nYdmJMSF7j9Vi9uz6	password123	Karan Verma (Suspended Test)	+91 98765 00002	Mumbai	India	USER	\N	t	t	t	\N	\N	\N	2026-11-07 10:29:39.934	2026-11-07 10:29:39.934	t
\.


--
-- Data for Name: _ConversationParticipants; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public."_ConversationParticipants" ("A", "B") FROM stdin;
\.


--
-- Name: Accreditation Accreditation_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public."Accreditation"
    ADD CONSTRAINT "Accreditation_pkey" PRIMARY KEY (id);


--
-- Name: Advertisement Advertisement_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public."Advertisement"
    ADD CONSTRAINT "Advertisement_pkey" PRIMARY KEY (id);


--
-- Name: Application Application_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public."Application"
    ADD CONSTRAINT "Application_pkey" PRIMARY KEY (id);


--
-- Name: City City_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public."City"
    ADD CONSTRAINT "City_pkey" PRIMARY KEY (id);


--
-- Name: CollegeEnquiry CollegeEnquiry_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public."CollegeEnquiry"
    ADD CONSTRAINT "CollegeEnquiry_pkey" PRIMARY KEY (id);


--
-- Name: CollegeFacility CollegeFacility_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public."CollegeFacility"
    ADD CONSTRAINT "CollegeFacility_pkey" PRIMARY KEY (id);


--
-- Name: CollegeImage CollegeImage_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public."CollegeImage"
    ADD CONSTRAINT "CollegeImage_pkey" PRIMARY KEY (id);


--
-- Name: CollegeProfile CollegeProfile_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public."CollegeProfile"
    ADD CONSTRAINT "CollegeProfile_pkey" PRIMARY KEY (id);


--
-- Name: CollegeReport CollegeReport_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public."CollegeReport"
    ADD CONSTRAINT "CollegeReport_pkey" PRIMARY KEY (id);


--
-- Name: College College_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public."College"
    ADD CONSTRAINT "College_pkey" PRIMARY KEY (id);


--
-- Name: Conversation Conversation_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public."Conversation"
    ADD CONSTRAINT "Conversation_pkey" PRIMARY KEY (id);


--
-- Name: CounsellingSession CounsellingSession_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public."CounsellingSession"
    ADD CONSTRAINT "CounsellingSession_pkey" PRIMARY KEY (id);


--
-- Name: Country Country_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public."Country"
    ADD CONSTRAINT "Country_pkey" PRIMARY KEY (id);


--
-- Name: Course Course_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public."Course"
    ADD CONSTRAINT "Course_pkey" PRIMARY KEY (id);


--
-- Name: EntranceExam EntranceExam_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public."EntranceExam"
    ADD CONSTRAINT "EntranceExam_pkey" PRIMARY KEY (id);


--
-- Name: Message Message_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public."Message"
    ADD CONSTRAINT "Message_pkey" PRIMARY KEY (id);


--
-- Name: Notification Notification_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public."Notification"
    ADD CONSTRAINT "Notification_pkey" PRIMARY KEY (id);


--
-- Name: RecentlyViewed RecentlyViewed_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public."RecentlyViewed"
    ADD CONSTRAINT "RecentlyViewed_pkey" PRIMARY KEY (id);


--
-- Name: Review Review_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public."Review"
    ADD CONSTRAINT "Review_pkey" PRIMARY KEY (id);


--
-- Name: Scholarship Scholarship_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public."Scholarship"
    ADD CONSTRAINT "Scholarship_pkey" PRIMARY KEY (id);


--
-- Name: Shortlist Shortlist_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public."Shortlist"
    ADD CONSTRAINT "Shortlist_pkey" PRIMARY KEY (id);


--
-- Name: SystemSetting SystemSetting_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public."SystemSetting"
    ADD CONSTRAINT "SystemSetting_pkey" PRIMARY KEY (id);


--
-- Name: User User_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public."User"
    ADD CONSTRAINT "User_pkey" PRIMARY KEY (id);


--
-- Name: _ConversationParticipants _ConversationParticipants_AB_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public."_ConversationParticipants"
    ADD CONSTRAINT "_ConversationParticipants_AB_pkey" PRIMARY KEY ("A", "B");


--
-- Name: Accreditation_collegeId_idx; Type: INDEX; Schema: public; Owner: postgres
--

CREATE INDEX "Accreditation_collegeId_idx" ON public."Accreditation" USING btree ("collegeId");


--
-- Name: Advertisement_displayOrder_idx; Type: INDEX; Schema: public; Owner: postgres
--

CREATE INDEX "Advertisement_displayOrder_idx" ON public."Advertisement" USING btree ("displayOrder");


--
-- Name: Advertisement_isActive_idx; Type: INDEX; Schema: public; Owner: postgres
--

CREATE INDEX "Advertisement_isActive_idx" ON public."Advertisement" USING btree ("isActive");


--
-- Name: Advertisement_isDummy_idx; Type: INDEX; Schema: public; Owner: postgres
--

CREATE INDEX "Advertisement_isDummy_idx" ON public."Advertisement" USING btree ("isDummy");


--
-- Name: Advertisement_isExclusive_idx; Type: INDEX; Schema: public; Owner: postgres
--

CREATE INDEX "Advertisement_isExclusive_idx" ON public."Advertisement" USING btree ("isExclusive");


--
-- Name: Advertisement_placement_idx; Type: INDEX; Schema: public; Owner: postgres
--

CREATE INDEX "Advertisement_placement_idx" ON public."Advertisement" USING btree (placement);


--
-- Name: Application_collegeId_idx; Type: INDEX; Schema: public; Owner: postgres
--

CREATE INDEX "Application_collegeId_idx" ON public."Application" USING btree ("collegeId");


--
-- Name: Application_courseId_idx; Type: INDEX; Schema: public; Owner: postgres
--

CREATE INDEX "Application_courseId_idx" ON public."Application" USING btree ("courseId");


--
-- Name: Application_createdAt_idx; Type: INDEX; Schema: public; Owner: postgres
--

CREATE INDEX "Application_createdAt_idx" ON public."Application" USING btree ("createdAt");


--
-- Name: Application_isDummy_idx; Type: INDEX; Schema: public; Owner: postgres
--

CREATE INDEX "Application_isDummy_idx" ON public."Application" USING btree ("isDummy");


--
-- Name: Application_status_idx; Type: INDEX; Schema: public; Owner: postgres
--

CREATE INDEX "Application_status_idx" ON public."Application" USING btree (status);


--
-- Name: Application_studentId_idx; Type: INDEX; Schema: public; Owner: postgres
--

CREATE INDEX "Application_studentId_idx" ON public."Application" USING btree ("studentId");


--
-- Name: City_countryId_idx; Type: INDEX; Schema: public; Owner: postgres
--

CREATE INDEX "City_countryId_idx" ON public."City" USING btree ("countryId");


--
-- Name: City_name_countryId_key; Type: INDEX; Schema: public; Owner: postgres
--

CREATE UNIQUE INDEX "City_name_countryId_key" ON public."City" USING btree (name, "countryId");


--
-- Name: CollegeEnquiry_collegeId_idx; Type: INDEX; Schema: public; Owner: postgres
--

CREATE INDEX "CollegeEnquiry_collegeId_idx" ON public."CollegeEnquiry" USING btree ("collegeId");


--
-- Name: CollegeEnquiry_createdAt_idx; Type: INDEX; Schema: public; Owner: postgres
--

CREATE INDEX "CollegeEnquiry_createdAt_idx" ON public."CollegeEnquiry" USING btree ("createdAt");


--
-- Name: CollegeEnquiry_isDummy_idx; Type: INDEX; Schema: public; Owner: postgres
--

CREATE INDEX "CollegeEnquiry_isDummy_idx" ON public."CollegeEnquiry" USING btree ("isDummy");


--
-- Name: CollegeEnquiry_status_idx; Type: INDEX; Schema: public; Owner: postgres
--

CREATE INDEX "CollegeEnquiry_status_idx" ON public."CollegeEnquiry" USING btree (status);


--
-- Name: CollegeEnquiry_studentId_idx; Type: INDEX; Schema: public; Owner: postgres
--

CREATE INDEX "CollegeEnquiry_studentId_idx" ON public."CollegeEnquiry" USING btree ("studentId");


--
-- Name: CollegeFacility_collegeId_idx; Type: INDEX; Schema: public; Owner: postgres
--

CREATE INDEX "CollegeFacility_collegeId_idx" ON public."CollegeFacility" USING btree ("collegeId");


--
-- Name: CollegeImage_collegeId_idx; Type: INDEX; Schema: public; Owner: postgres
--

CREATE INDEX "CollegeImage_collegeId_idx" ON public."CollegeImage" USING btree ("collegeId");


--
-- Name: CollegeImage_isPrimary_idx; Type: INDEX; Schema: public; Owner: postgres
--

CREATE INDEX "CollegeImage_isPrimary_idx" ON public."CollegeImage" USING btree ("isPrimary");


--
-- Name: CollegeProfile_userId_key; Type: INDEX; Schema: public; Owner: postgres
--

CREATE UNIQUE INDEX "CollegeProfile_userId_key" ON public."CollegeProfile" USING btree ("userId");


--
-- Name: CollegeReport_collegeId_idx; Type: INDEX; Schema: public; Owner: postgres
--

CREATE INDEX "CollegeReport_collegeId_idx" ON public."CollegeReport" USING btree ("collegeId");


--
-- Name: CollegeReport_createdAt_idx; Type: INDEX; Schema: public; Owner: postgres
--

CREATE INDEX "CollegeReport_createdAt_idx" ON public."CollegeReport" USING btree ("createdAt");


--
-- Name: CollegeReport_isDummy_idx; Type: INDEX; Schema: public; Owner: postgres
--

CREATE INDEX "CollegeReport_isDummy_idx" ON public."CollegeReport" USING btree ("isDummy");


--
-- Name: CollegeReport_reporterId_idx; Type: INDEX; Schema: public; Owner: postgres
--

CREATE INDEX "CollegeReport_reporterId_idx" ON public."CollegeReport" USING btree ("reporterId");


--
-- Name: College_cityId_idx; Type: INDEX; Schema: public; Owner: postgres
--

CREATE INDEX "College_cityId_idx" ON public."College" USING btree ("cityId");


--
-- Name: College_collegeType_idx; Type: INDEX; Schema: public; Owner: postgres
--

CREATE INDEX "College_collegeType_idx" ON public."College" USING btree ("collegeType");


--
-- Name: College_countryId_idx; Type: INDEX; Schema: public; Owner: postgres
--

CREATE INDEX "College_countryId_idx" ON public."College" USING btree ("countryId");


--
-- Name: College_createdAt_idx; Type: INDEX; Schema: public; Owner: postgres
--

CREATE INDEX "College_createdAt_idx" ON public."College" USING btree ("createdAt");


--
-- Name: College_isDummy_idx; Type: INDEX; Schema: public; Owner: postgres
--

CREATE INDEX "College_isDummy_idx" ON public."College" USING btree ("isDummy");


--
-- Name: College_isFeatured_idx; Type: INDEX; Schema: public; Owner: postgres
--

CREATE INDEX "College_isFeatured_idx" ON public."College" USING btree ("isFeatured");


--
-- Name: College_isVerified_idx; Type: INDEX; Schema: public; Owner: postgres
--

CREATE INDEX "College_isVerified_idx" ON public."College" USING btree ("isVerified");


--
-- Name: College_nirfRanking_idx; Type: INDEX; Schema: public; Owner: postgres
--

CREATE INDEX "College_nirfRanking_idx" ON public."College" USING btree ("nirfRanking");


--
-- Name: College_ownerId_idx; Type: INDEX; Schema: public; Owner: postgres
--

CREATE INDEX "College_ownerId_idx" ON public."College" USING btree ("ownerId");


--
-- Name: College_slug_key; Type: INDEX; Schema: public; Owner: postgres
--

CREATE UNIQUE INDEX "College_slug_key" ON public."College" USING btree (slug);


--
-- Name: College_status_idx; Type: INDEX; Schema: public; Owner: postgres
--

CREATE INDEX "College_status_idx" ON public."College" USING btree (status);


--
-- Name: Conversation_collegeId_idx; Type: INDEX; Schema: public; Owner: postgres
--

CREATE INDEX "Conversation_collegeId_idx" ON public."Conversation" USING btree ("collegeId");


--
-- Name: Conversation_updatedAt_idx; Type: INDEX; Schema: public; Owner: postgres
--

CREATE INDEX "Conversation_updatedAt_idx" ON public."Conversation" USING btree ("updatedAt");


--
-- Name: CounsellingSession_collegeId_idx; Type: INDEX; Schema: public; Owner: postgres
--

CREATE INDEX "CounsellingSession_collegeId_idx" ON public."CounsellingSession" USING btree ("collegeId");


--
-- Name: CounsellingSession_createdAt_idx; Type: INDEX; Schema: public; Owner: postgres
--

CREATE INDEX "CounsellingSession_createdAt_idx" ON public."CounsellingSession" USING btree ("createdAt");


--
-- Name: CounsellingSession_date_idx; Type: INDEX; Schema: public; Owner: postgres
--

CREATE INDEX "CounsellingSession_date_idx" ON public."CounsellingSession" USING btree (date);


--
-- Name: CounsellingSession_status_idx; Type: INDEX; Schema: public; Owner: postgres
--

CREATE INDEX "CounsellingSession_status_idx" ON public."CounsellingSession" USING btree (status);


--
-- Name: CounsellingSession_studentId_idx; Type: INDEX; Schema: public; Owner: postgres
--

CREATE INDEX "CounsellingSession_studentId_idx" ON public."CounsellingSession" USING btree ("studentId");


--
-- Name: Country_code_idx; Type: INDEX; Schema: public; Owner: postgres
--

CREATE INDEX "Country_code_idx" ON public."Country" USING btree (code);


--
-- Name: Country_code_key; Type: INDEX; Schema: public; Owner: postgres
--

CREATE UNIQUE INDEX "Country_code_key" ON public."Country" USING btree (code);


--
-- Name: Country_name_key; Type: INDEX; Schema: public; Owner: postgres
--

CREATE UNIQUE INDEX "Country_name_key" ON public."Country" USING btree (name);


--
-- Name: Course_collegeId_idx; Type: INDEX; Schema: public; Owner: postgres
--

CREATE INDEX "Course_collegeId_idx" ON public."Course" USING btree ("collegeId");


--
-- Name: Course_degree_idx; Type: INDEX; Schema: public; Owner: postgres
--

CREATE INDEX "Course_degree_idx" ON public."Course" USING btree (degree);


--
-- Name: Course_isActive_idx; Type: INDEX; Schema: public; Owner: postgres
--

CREATE INDEX "Course_isActive_idx" ON public."Course" USING btree ("isActive");


--
-- Name: Course_isDummy_idx; Type: INDEX; Schema: public; Owner: postgres
--

CREATE INDEX "Course_isDummy_idx" ON public."Course" USING btree ("isDummy");


--
-- Name: Course_mode_idx; Type: INDEX; Schema: public; Owner: postgres
--

CREATE INDEX "Course_mode_idx" ON public."Course" USING btree (mode);


--
-- Name: Course_stream_idx; Type: INDEX; Schema: public; Owner: postgres
--

CREATE INDEX "Course_stream_idx" ON public."Course" USING btree (stream);


--
-- Name: EntranceExam_countryId_idx; Type: INDEX; Schema: public; Owner: postgres
--

CREATE INDEX "EntranceExam_countryId_idx" ON public."EntranceExam" USING btree ("countryId");


--
-- Name: EntranceExam_isDummy_idx; Type: INDEX; Schema: public; Owner: postgres
--

CREATE INDEX "EntranceExam_isDummy_idx" ON public."EntranceExam" USING btree ("isDummy");


--
-- Name: EntranceExam_isFeatured_idx; Type: INDEX; Schema: public; Owner: postgres
--

CREATE INDEX "EntranceExam_isFeatured_idx" ON public."EntranceExam" USING btree ("isFeatured");


--
-- Name: EntranceExam_name_key; Type: INDEX; Schema: public; Owner: postgres
--

CREATE UNIQUE INDEX "EntranceExam_name_key" ON public."EntranceExam" USING btree (name);


--
-- Name: EntranceExam_stream_idx; Type: INDEX; Schema: public; Owner: postgres
--

CREATE INDEX "EntranceExam_stream_idx" ON public."EntranceExam" USING btree (stream);


--
-- Name: Message_conversationId_idx; Type: INDEX; Schema: public; Owner: postgres
--

CREATE INDEX "Message_conversationId_idx" ON public."Message" USING btree ("conversationId");


--
-- Name: Message_createdAt_idx; Type: INDEX; Schema: public; Owner: postgres
--

CREATE INDEX "Message_createdAt_idx" ON public."Message" USING btree ("createdAt");


--
-- Name: Message_isRead_idx; Type: INDEX; Schema: public; Owner: postgres
--

CREATE INDEX "Message_isRead_idx" ON public."Message" USING btree ("isRead");


--
-- Name: Message_receiverId_idx; Type: INDEX; Schema: public; Owner: postgres
--

CREATE INDEX "Message_receiverId_idx" ON public."Message" USING btree ("receiverId");


--
-- Name: Message_senderId_idx; Type: INDEX; Schema: public; Owner: postgres
--

CREATE INDEX "Message_senderId_idx" ON public."Message" USING btree ("senderId");


--
-- Name: Notification_createdAt_idx; Type: INDEX; Schema: public; Owner: postgres
--

CREATE INDEX "Notification_createdAt_idx" ON public."Notification" USING btree ("createdAt");


--
-- Name: Notification_isRead_idx; Type: INDEX; Schema: public; Owner: postgres
--

CREATE INDEX "Notification_isRead_idx" ON public."Notification" USING btree ("isRead");


--
-- Name: Notification_userId_idx; Type: INDEX; Schema: public; Owner: postgres
--

CREATE INDEX "Notification_userId_idx" ON public."Notification" USING btree ("userId");


--
-- Name: RecentlyViewed_collegeId_idx; Type: INDEX; Schema: public; Owner: postgres
--

CREATE INDEX "RecentlyViewed_collegeId_idx" ON public."RecentlyViewed" USING btree ("collegeId");


--
-- Name: RecentlyViewed_userId_collegeId_key; Type: INDEX; Schema: public; Owner: postgres
--

CREATE UNIQUE INDEX "RecentlyViewed_userId_collegeId_key" ON public."RecentlyViewed" USING btree ("userId", "collegeId");


--
-- Name: RecentlyViewed_userId_idx; Type: INDEX; Schema: public; Owner: postgres
--

CREATE INDEX "RecentlyViewed_userId_idx" ON public."RecentlyViewed" USING btree ("userId");


--
-- Name: RecentlyViewed_viewedAt_idx; Type: INDEX; Schema: public; Owner: postgres
--

CREATE INDEX "RecentlyViewed_viewedAt_idx" ON public."RecentlyViewed" USING btree ("viewedAt");


--
-- Name: Review_collegeId_idx; Type: INDEX; Schema: public; Owner: postgres
--

CREATE INDEX "Review_collegeId_idx" ON public."Review" USING btree ("collegeId");


--
-- Name: Review_reviewerId_collegeId_key; Type: INDEX; Schema: public; Owner: postgres
--

CREATE UNIQUE INDEX "Review_reviewerId_collegeId_key" ON public."Review" USING btree ("reviewerId", "collegeId");


--
-- Name: Review_reviewerId_idx; Type: INDEX; Schema: public; Owner: postgres
--

CREATE INDEX "Review_reviewerId_idx" ON public."Review" USING btree ("reviewerId");


--
-- Name: Scholarship_countryId_idx; Type: INDEX; Schema: public; Owner: postgres
--

CREATE INDEX "Scholarship_countryId_idx" ON public."Scholarship" USING btree ("countryId");


--
-- Name: Scholarship_degree_idx; Type: INDEX; Schema: public; Owner: postgres
--

CREATE INDEX "Scholarship_degree_idx" ON public."Scholarship" USING btree (degree);


--
-- Name: Scholarship_isDummy_idx; Type: INDEX; Schema: public; Owner: postgres
--

CREATE INDEX "Scholarship_isDummy_idx" ON public."Scholarship" USING btree ("isDummy");


--
-- Name: Scholarship_isFeatured_idx; Type: INDEX; Schema: public; Owner: postgres
--

CREATE INDEX "Scholarship_isFeatured_idx" ON public."Scholarship" USING btree ("isFeatured");


--
-- Name: Scholarship_stream_idx; Type: INDEX; Schema: public; Owner: postgres
--

CREATE INDEX "Scholarship_stream_idx" ON public."Scholarship" USING btree (stream);


--
-- Name: Shortlist_collegeId_idx; Type: INDEX; Schema: public; Owner: postgres
--

CREATE INDEX "Shortlist_collegeId_idx" ON public."Shortlist" USING btree ("collegeId");


--
-- Name: Shortlist_userId_collegeId_key; Type: INDEX; Schema: public; Owner: postgres
--

CREATE UNIQUE INDEX "Shortlist_userId_collegeId_key" ON public."Shortlist" USING btree ("userId", "collegeId");


--
-- Name: Shortlist_userId_idx; Type: INDEX; Schema: public; Owner: postgres
--

CREATE INDEX "Shortlist_userId_idx" ON public."Shortlist" USING btree ("userId");


--
-- Name: SystemSetting_key_idx; Type: INDEX; Schema: public; Owner: postgres
--

CREATE INDEX "SystemSetting_key_idx" ON public."SystemSetting" USING btree (key);


--
-- Name: SystemSetting_key_key; Type: INDEX; Schema: public; Owner: postgres
--

CREATE UNIQUE INDEX "SystemSetting_key_key" ON public."SystemSetting" USING btree (key);


--
-- Name: User_customId_key; Type: INDEX; Schema: public; Owner: postgres
--

CREATE UNIQUE INDEX "User_customId_key" ON public."User" USING btree ("customId");


--
-- Name: User_email_idx; Type: INDEX; Schema: public; Owner: postgres
--

CREATE INDEX "User_email_idx" ON public."User" USING btree (email);


--
-- Name: User_email_key; Type: INDEX; Schema: public; Owner: postgres
--

CREATE UNIQUE INDEX "User_email_key" ON public."User" USING btree (email);


--
-- Name: User_isDummy_idx; Type: INDEX; Schema: public; Owner: postgres
--

CREATE INDEX "User_isDummy_idx" ON public."User" USING btree ("isDummy");


--
-- Name: User_role_idx; Type: INDEX; Schema: public; Owner: postgres
--

CREATE INDEX "User_role_idx" ON public."User" USING btree (role);


--
-- Name: _ConversationParticipants_B_index; Type: INDEX; Schema: public; Owner: postgres
--

CREATE INDEX "_ConversationParticipants_B_index" ON public."_ConversationParticipants" USING btree ("B");


--
-- Name: Accreditation Accreditation_collegeId_fkey; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public."Accreditation"
    ADD CONSTRAINT "Accreditation_collegeId_fkey" FOREIGN KEY ("collegeId") REFERENCES public."College"(id) ON UPDATE CASCADE ON DELETE CASCADE;


--
-- Name: Application Application_collegeId_fkey; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public."Application"
    ADD CONSTRAINT "Application_collegeId_fkey" FOREIGN KEY ("collegeId") REFERENCES public."College"(id) ON UPDATE CASCADE ON DELETE CASCADE;


--
-- Name: Application Application_courseId_fkey; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public."Application"
    ADD CONSTRAINT "Application_courseId_fkey" FOREIGN KEY ("courseId") REFERENCES public."Course"(id) ON UPDATE CASCADE ON DELETE SET NULL;


--
-- Name: Application Application_studentId_fkey; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public."Application"
    ADD CONSTRAINT "Application_studentId_fkey" FOREIGN KEY ("studentId") REFERENCES public."User"(id) ON UPDATE CASCADE ON DELETE CASCADE;


--
-- Name: City City_countryId_fkey; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public."City"
    ADD CONSTRAINT "City_countryId_fkey" FOREIGN KEY ("countryId") REFERENCES public."Country"(id) ON UPDATE CASCADE ON DELETE CASCADE;


--
-- Name: CollegeEnquiry CollegeEnquiry_collegeId_fkey; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public."CollegeEnquiry"
    ADD CONSTRAINT "CollegeEnquiry_collegeId_fkey" FOREIGN KEY ("collegeId") REFERENCES public."College"(id) ON UPDATE CASCADE ON DELETE CASCADE;


--
-- Name: CollegeEnquiry CollegeEnquiry_studentId_fkey; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public."CollegeEnquiry"
    ADD CONSTRAINT "CollegeEnquiry_studentId_fkey" FOREIGN KEY ("studentId") REFERENCES public."User"(id) ON UPDATE CASCADE ON DELETE CASCADE;


--
-- Name: CollegeFacility CollegeFacility_collegeId_fkey; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public."CollegeFacility"
    ADD CONSTRAINT "CollegeFacility_collegeId_fkey" FOREIGN KEY ("collegeId") REFERENCES public."College"(id) ON UPDATE CASCADE ON DELETE CASCADE;


--
-- Name: CollegeImage CollegeImage_collegeId_fkey; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public."CollegeImage"
    ADD CONSTRAINT "CollegeImage_collegeId_fkey" FOREIGN KEY ("collegeId") REFERENCES public."College"(id) ON UPDATE CASCADE ON DELETE CASCADE;


--
-- Name: CollegeProfile CollegeProfile_userId_fkey; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public."CollegeProfile"
    ADD CONSTRAINT "CollegeProfile_userId_fkey" FOREIGN KEY ("userId") REFERENCES public."User"(id) ON UPDATE CASCADE ON DELETE CASCADE;


--
-- Name: CollegeReport CollegeReport_collegeId_fkey; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public."CollegeReport"
    ADD CONSTRAINT "CollegeReport_collegeId_fkey" FOREIGN KEY ("collegeId") REFERENCES public."College"(id) ON UPDATE CASCADE ON DELETE CASCADE;


--
-- Name: CollegeReport CollegeReport_reporterId_fkey; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public."CollegeReport"
    ADD CONSTRAINT "CollegeReport_reporterId_fkey" FOREIGN KEY ("reporterId") REFERENCES public."User"(id) ON UPDATE CASCADE ON DELETE CASCADE;


--
-- Name: College College_cityId_fkey; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public."College"
    ADD CONSTRAINT "College_cityId_fkey" FOREIGN KEY ("cityId") REFERENCES public."City"(id) ON UPDATE CASCADE ON DELETE RESTRICT;


--
-- Name: College College_countryId_fkey; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public."College"
    ADD CONSTRAINT "College_countryId_fkey" FOREIGN KEY ("countryId") REFERENCES public."Country"(id) ON UPDATE CASCADE ON DELETE RESTRICT;


--
-- Name: College College_ownerId_fkey; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public."College"
    ADD CONSTRAINT "College_ownerId_fkey" FOREIGN KEY ("ownerId") REFERENCES public."User"(id) ON UPDATE CASCADE ON DELETE CASCADE;


--
-- Name: Conversation Conversation_collegeId_fkey; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public."Conversation"
    ADD CONSTRAINT "Conversation_collegeId_fkey" FOREIGN KEY ("collegeId") REFERENCES public."College"(id) ON UPDATE CASCADE ON DELETE SET NULL;


--
-- Name: CounsellingSession CounsellingSession_collegeId_fkey; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public."CounsellingSession"
    ADD CONSTRAINT "CounsellingSession_collegeId_fkey" FOREIGN KEY ("collegeId") REFERENCES public."College"(id) ON UPDATE CASCADE ON DELETE CASCADE;


--
-- Name: CounsellingSession CounsellingSession_studentId_fkey; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public."CounsellingSession"
    ADD CONSTRAINT "CounsellingSession_studentId_fkey" FOREIGN KEY ("studentId") REFERENCES public."User"(id) ON UPDATE CASCADE ON DELETE CASCADE;


--
-- Name: Course Course_collegeId_fkey; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public."Course"
    ADD CONSTRAINT "Course_collegeId_fkey" FOREIGN KEY ("collegeId") REFERENCES public."College"(id) ON UPDATE CASCADE ON DELETE CASCADE;


--
-- Name: EntranceExam EntranceExam_countryId_fkey; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public."EntranceExam"
    ADD CONSTRAINT "EntranceExam_countryId_fkey" FOREIGN KEY ("countryId") REFERENCES public."Country"(id) ON UPDATE CASCADE ON DELETE SET NULL;


--
-- Name: Message Message_conversationId_fkey; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public."Message"
    ADD CONSTRAINT "Message_conversationId_fkey" FOREIGN KEY ("conversationId") REFERENCES public."Conversation"(id) ON UPDATE CASCADE ON DELETE CASCADE;


--
-- Name: Message Message_receiverId_fkey; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public."Message"
    ADD CONSTRAINT "Message_receiverId_fkey" FOREIGN KEY ("receiverId") REFERENCES public."User"(id) ON UPDATE CASCADE ON DELETE CASCADE;


--
-- Name: Message Message_senderId_fkey; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public."Message"
    ADD CONSTRAINT "Message_senderId_fkey" FOREIGN KEY ("senderId") REFERENCES public."User"(id) ON UPDATE CASCADE ON DELETE CASCADE;


--
-- Name: Notification Notification_userId_fkey; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public."Notification"
    ADD CONSTRAINT "Notification_userId_fkey" FOREIGN KEY ("userId") REFERENCES public."User"(id) ON UPDATE CASCADE ON DELETE CASCADE;


--
-- Name: RecentlyViewed RecentlyViewed_collegeId_fkey; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public."RecentlyViewed"
    ADD CONSTRAINT "RecentlyViewed_collegeId_fkey" FOREIGN KEY ("collegeId") REFERENCES public."College"(id) ON UPDATE CASCADE ON DELETE CASCADE;


--
-- Name: RecentlyViewed RecentlyViewed_userId_fkey; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public."RecentlyViewed"
    ADD CONSTRAINT "RecentlyViewed_userId_fkey" FOREIGN KEY ("userId") REFERENCES public."User"(id) ON UPDATE CASCADE ON DELETE CASCADE;


--
-- Name: Review Review_collegeId_fkey; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public."Review"
    ADD CONSTRAINT "Review_collegeId_fkey" FOREIGN KEY ("collegeId") REFERENCES public."College"(id) ON UPDATE CASCADE ON DELETE CASCADE;


--
-- Name: Review Review_collegeProfileId_fkey; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public."Review"
    ADD CONSTRAINT "Review_collegeProfileId_fkey" FOREIGN KEY ("collegeProfileId") REFERENCES public."CollegeProfile"(id) ON UPDATE CASCADE ON DELETE SET NULL;


--
-- Name: Review Review_reviewerId_fkey; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public."Review"
    ADD CONSTRAINT "Review_reviewerId_fkey" FOREIGN KEY ("reviewerId") REFERENCES public."User"(id) ON UPDATE CASCADE ON DELETE CASCADE;


--
-- Name: Scholarship Scholarship_countryId_fkey; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public."Scholarship"
    ADD CONSTRAINT "Scholarship_countryId_fkey" FOREIGN KEY ("countryId") REFERENCES public."Country"(id) ON UPDATE CASCADE ON DELETE SET NULL;


--
-- Name: Shortlist Shortlist_collegeId_fkey; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public."Shortlist"
    ADD CONSTRAINT "Shortlist_collegeId_fkey" FOREIGN KEY ("collegeId") REFERENCES public."College"(id) ON UPDATE CASCADE ON DELETE CASCADE;


--
-- Name: Shortlist Shortlist_userId_fkey; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public."Shortlist"
    ADD CONSTRAINT "Shortlist_userId_fkey" FOREIGN KEY ("userId") REFERENCES public."User"(id) ON UPDATE CASCADE ON DELETE CASCADE;


--
-- Name: _ConversationParticipants _ConversationParticipants_A_fkey; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public."_ConversationParticipants"
    ADD CONSTRAINT "_ConversationParticipants_A_fkey" FOREIGN KEY ("A") REFERENCES public."Conversation"(id) ON UPDATE CASCADE ON DELETE CASCADE;


--
-- Name: _ConversationParticipants _ConversationParticipants_B_fkey; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public."_ConversationParticipants"
    ADD CONSTRAINT "_ConversationParticipants_B_fkey" FOREIGN KEY ("B") REFERENCES public."User"(id) ON UPDATE CASCADE ON DELETE CASCADE;


--
-- PostgreSQL database dump complete
--

\unrestrict yLCgRYCbcCYS8mri3cpYbkcXd2tOxxBvh7qmsOo11zjLvTchS2gcYgsJpIax4Jt

