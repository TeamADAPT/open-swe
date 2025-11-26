import { redirect } from "next/navigation";

export default function GithubSetupPage({
  searchParams,
}: {
  searchParams: { installation_id?: string; setup_action?: string };
}) {
  const { installation_id, setup_action } = searchParams;

  // Log the installation for debugging
  console.log("GitHub App Installation:", {
    installation_id,
    setup_action,
  });

  // Redirect to the home page after successful installation
  redirect("/?installation_id=" + installation_id);
}
