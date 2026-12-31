# Alistigamahsite

[![Hosting](https://img.shields.io/badge/Hosting-Truehost-blue)](https://truehost.com/)
[![Live Site](https://img.shields.io/badge/Website-Online-success)](https://yourusername.github.io)

## Applicant Google sign-in

Applicant Google sign-in uses Supabase Auth. Configure the provider before using the Google button:

1. In Google Cloud Console, create a **Web application** OAuth client. Add the Supabase callback URL shown in **Supabase → Authentication → Sign In / Providers → Google** as an authorized redirect URI.
2. Enable Google under **Supabase → Authentication → Sign In / Providers**, and enter the OAuth client ID and secret from Google Cloud Console.
3. In **Supabase → Authentication → URL Configuration**, set the site URL to `https://www.alistiqaamahflyinwingsacademy.com.ng` and allow `https://www.alistiqaamahflyinwingsacademy.com.ng/auth/callback.html` as a redirect URL.

The callback creates a `profiles` row with the `applicant` role for a first-time Google user, reuses an existing applicant profile, and rejects an existing profile assigned to another role. The signed-in user must be allowed by the `profiles` table's Row Level Security policies to select their own profile and insert a profile row whose `id` matches their authenticated user ID.
