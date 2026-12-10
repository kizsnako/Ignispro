export type TopicKey =
  | 'all'
  | 'industry_organization'
  | 'technology'
  | 'methods'
  | 'production';

export interface TopicMeta {
  id: TopicKey;
  label: string;
  color: string;
  bgTint: string;
  borderTint: string;
}

export const TOPICS: TopicMeta[] = [
  {
    id: 'all',
    label: 'Барлық тақырыптар',
    color: '#FF5E1A',
    bgTint: 'bg-[#FF5E1A]/15 text-[#FF7A40]',
    borderTint: 'border-[#FF5E1A]/40',
  },
  {
    id: 'industry_organization',
    label: 'Саланы ұйымдастыру',
    color: '#38BDF8',
    bgTint: 'bg-sky-500/15 text-sky-300',
    borderTint: 'border-sky-400/35',
  },
  {
    id: 'technology',
    label: 'Технология негіздері',
    color: '#FF5E1A',
    bgTint: 'bg-[#FF5E1A]/15 text-[#FF8047]',
    borderTint: 'border-[#FF5E1A]/35',
  },
  {
    id: 'methods',
    label: 'Зерттеу әдістері',
    color: '#00E676',
    bgTint: 'bg-[#00E676]/15 text-[#00E676]',
    borderTint: 'border-[#00E676]/35',
  },
  {
    id: 'production',
    label: 'Өндірістік үдеріс',
    color: '#FFB800',
    bgTint: 'bg-[#FFB800]/15 text-[#FFB800]',
    borderTint: 'border-[#FFB800]/35',
  },
];

export const TOPIC_LABELS: Record<string, string> = Object.fromEntries(
  TOPICS.map((t) => [t.id, t.label])
);

export function getTopicLabel(topic: string): string {
  return TOPIC_LABELS[topic] ?? topic;
}
