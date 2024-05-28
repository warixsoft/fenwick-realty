export type Profile = {
  id: string;
  full_name: string;
  email: string | null;
  role: "buyer" | "agent";
};

export type Listing = {
  id: string;
  title: string;
  suburb: string;
  beds: number;
  baths: number;
  price_cents: number;
  status: string;
  notes: string | null;
};

export type Inquiry = {
  id: string;
  user_id: string;
  listing_id: string;
  message: string;
  status: string;
  created_at: string;
};
