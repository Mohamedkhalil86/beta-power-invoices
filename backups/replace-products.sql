-- Safe catalog replacement generated from backups/catalog-backup.json.
-- Guarded against a changed live catalog, mismatched backup, duplicates, and any foreign key involving public.products.
-- No invoices or other permanent tables are written.
-- Run this entire file at once in Supabase SQL Editor.
-- The delete, insert, and checks are inside one DO statement in one transaction. Any exception aborts the statement/transaction; COMMIT is not reached.
-- If SQL Editor leaves a failed transaction open, run ROLLBACK; before retrying.

BEGIN;
SET LOCAL lock_timeout = '5s';
SET LOCAL statement_timeout = '120s';
LOCK TABLE public.products IN ACCESS EXCLUSIVE MODE;

DO $replace_products$
DECLARE
  v_new_catalog jsonb := $new_catalog_json$[
  {
    "id": "catalog-1",
    "name": "كابل ألومنيوم 16 مم - خفيف",
    "category": "كابلات ألومنيوم AL/PVC 0.6/1KV",
    "price": 690,
    "updatedAt": "2026-12-03T14:16:15.496Z"
  },
  {
    "id": "catalog-2",
    "name": "كابل ألومنيوم 16 مم - وسط",
    "category": "كابلات ألومنيوم AL/PVC 0.6/1KV",
    "price": 1289.99,
    "updatedAt": "2026-12-03T14:16:15.496Z"
  },
  {
    "id": "catalog-3",
    "name": "كابل ألومنيوم 16 مم - تقيل",
    "category": "كابلات ألومنيوم AL/PVC 0.6/1KV",
    "price": 1583,
    "updatedAt": "2026-12-03T14:16:15.496Z"
  },
  {
    "id": "catalog-4",
    "name": "كابل ألومنيوم 25 مم - خفيف",
    "category": "كابلات ألومنيوم AL/PVC 0.6/1KV",
    "price": 0,
    "updatedAt": "2026-12-03T14:16:15.496Z"
  },
  {
    "id": "catalog-5",
    "name": "كابل ألومنيوم 25 مم - وسط",
    "category": "كابلات ألومنيوم AL/PVC 0.6/1KV",
    "price": 1604.99,
    "updatedAt": "2026-12-03T14:16:15.496Z"
  },
  {
    "id": "catalog-6",
    "name": "كابل ألومنيوم 25 مم - تقيل",
    "category": "كابلات ألومنيوم AL/PVC 0.6/1KV",
    "price": 2309.99,
    "updatedAt": "2026-12-03T14:16:15.496Z"
  },
  {
    "id": "catalog-7",
    "name": "كابل ألومنيوم 35 مم - خفيف",
    "category": "كابلات ألومنيوم AL/PVC 0.6/1KV",
    "price": 1658,
    "updatedAt": "2026-12-03T14:16:15.496Z"
  },
  {
    "id": "catalog-8",
    "name": "كابل ألومنيوم 35 مم - وسط",
    "category": "كابلات ألومنيوم AL/PVC 0.6/1KV",
    "price": 2377.99,
    "updatedAt": "2026-12-03T14:16:15.496Z"
  },
  {
    "id": "catalog-9",
    "name": "كابل ألومنيوم 35 مم - تقيل",
    "category": "كابلات ألومنيوم AL/PVC 0.6/1KV",
    "price": 2872.99,
    "updatedAt": "2026-12-03T14:16:15.496Z"
  },
  {
    "id": "catalog-10",
    "name": "كابل ألومنيوم 50 مم - خفيف",
    "category": "كابلات ألومنيوم AL/PVC 0.6/1KV",
    "price": 0,
    "updatedAt": "2026-12-03T14:16:15.496Z"
  },
  {
    "id": "catalog-11",
    "name": "كابل ألومنيوم 50 مم - وسط",
    "category": "كابلات ألومنيوم AL/PVC 0.6/1KV",
    "price": 0,
    "updatedAt": "2026-12-03T14:16:15.496Z"
  },
  {
    "id": "catalog-12",
    "name": "كابل ألومنيوم 50 مم - تقيل",
    "category": "كابلات ألومنيوم AL/PVC 0.6/1KV",
    "price": 3922.99,
    "updatedAt": "2026-12-03T14:16:15.496Z"
  },
  {
    "id": "catalog-13",
    "name": "كابل ألومنيوم 70 مم - خفيف",
    "category": "كابلات ألومنيوم AL/PVC 0.6/1KV",
    "price": 4199.98,
    "updatedAt": "2026-12-03T14:16:15.496Z"
  },
  {
    "id": "catalog-14",
    "name": "كابل ألومنيوم 70 مم - وسط",
    "category": "كابلات ألومنيوم AL/PVC 0.6/1KV",
    "price": 5039.98,
    "updatedAt": "2026-12-03T14:16:15.496Z"
  },
  {
    "id": "catalog-15",
    "name": "كابل ألومنيوم 70 مم - تقيل",
    "category": "كابلات ألومنيوم AL/PVC 0.6/1KV",
    "price": 6239.98,
    "updatedAt": "2026-12-03T14:16:15.496Z"
  },
  {
    "id": "catalog-16",
    "name": "كابل ألومنيوم 95 مم - خفيف",
    "category": "كابلات ألومنيوم AL/PVC 0.6/1KV",
    "price": 0,
    "updatedAt": "2026-12-03T14:16:15.496Z"
  },
  {
    "id": "catalog-17",
    "name": "كابل ألومنيوم 95 مم - وسط",
    "category": "كابلات ألومنيوم AL/PVC 0.6/1KV",
    "price": 0,
    "updatedAt": "2026-12-03T14:16:15.496Z"
  },
  {
    "id": "catalog-18",
    "name": "كابل ألومنيوم 95 مم - تقيل",
    "category": "كابلات ألومنيوم AL/PVC 0.6/1KV",
    "price": 0,
    "updatedAt": "2026-12-03T14:16:15.496Z"
  },
  {
    "id": "catalog-19",
    "name": "كابل ألومنيوم 120 مم - خفيف",
    "category": "كابلات ألومنيوم AL/PVC 0.6/1KV",
    "price": 0,
    "updatedAt": "2026-12-03T14:16:15.496Z"
  },
  {
    "id": "catalog-20",
    "name": "كابل ألومنيوم 120 مم - وسط",
    "category": "كابلات ألومنيوم AL/PVC 0.6/1KV",
    "price": 0,
    "updatedAt": "2026-12-03T14:16:15.496Z"
  },
  {
    "id": "catalog-21",
    "name": "كابل ألومنيوم 120 مم - تقيل",
    "category": "كابلات ألومنيوم AL/PVC 0.6/1KV",
    "price": 0,
    "updatedAt": "2026-12-03T14:16:15.496Z"
  },
  {
    "id": "catalog-22",
    "name": "كابل نحاس مسلح 4x10",
    "category": "كابلات نحاس ضغط منخفض CU/XLPE/PVC 0.6/1KV",
    "price": 463
  },
  {
    "id": "catalog-23",
    "name": "كابل نحاس ترمو 4x10",
    "category": "كابلات نحاس ضغط منخفض CU/XLPE/PVC 0.6/1KV",
    "price": 416
  },
  {
    "id": "catalog-24",
    "name": "كابل نحاس مسلح 4x16",
    "category": "كابلات نحاس ضغط منخفض CU/XLPE/PVC 0.6/1KV",
    "price": 673
  },
  {
    "id": "catalog-25",
    "name": "كابل نحاس ترمو 4x16",
    "category": "كابلات نحاس ضغط منخفض CU/XLPE/PVC 0.6/1KV",
    "price": 614
  },
  {
    "id": "catalog-26",
    "name": "كابل نحاس مسلح 4x25",
    "category": "كابلات نحاس ضغط منخفض CU/XLPE/PVC 0.6/1KV",
    "price": 1129
  },
  {
    "id": "catalog-27",
    "name": "كابل نحاس ترمو 4x25",
    "category": "كابلات نحاس ضغط منخفض CU/XLPE/PVC 0.6/1KV",
    "price": 1069
  },
  {
    "id": "catalog-28",
    "name": "كابل نحاس مسلح 4x35",
    "category": "كابلات نحاس ضغط منخفض CU/XLPE/PVC 0.6/1KV",
    "price": 1525
  },
  {
    "id": "catalog-29",
    "name": "كابل نحاس ترمو 4x35",
    "category": "كابلات نحاس ضغط منخفض CU/XLPE/PVC 0.6/1KV",
    "price": 1434
  },
  {
    "id": "catalog-30",
    "name": "كابل نحاس مسلح 3x35+16",
    "category": "كابلات نحاس ضغط منخفض CU/XLPE/PVC 0.6/1KV",
    "price": 1426
  },
  {
    "id": "catalog-31",
    "name": "كابل نحاس ترمو 3x35+16",
    "category": "كابلات نحاس ضغط منخفض CU/XLPE/PVC 0.6/1KV",
    "price": 1327
  },
  {
    "id": "catalog-32",
    "name": "كابل نحاس مسلح 3x50+25",
    "category": "كابلات نحاس ضغط منخفض CU/XLPE/PVC 0.6/1KV",
    "price": 1940
  },
  {
    "id": "catalog-33",
    "name": "كابل نحاس ترمو 3x50+25",
    "category": "كابلات نحاس ضغط منخفض CU/XLPE/PVC 0.6/1KV",
    "price": 1806
  },
  {
    "id": "catalog-34",
    "name": "كابل نحاس مسلح 3x70+35",
    "category": "كابلات نحاس ضغط منخفض CU/XLPE/PVC 0.6/1KV",
    "price": 2732
  },
  {
    "id": "catalog-35",
    "name": "كابل نحاس ترمو 3x70+35",
    "category": "كابلات نحاس ضغط منخفض CU/XLPE/PVC 0.6/1KV",
    "price": 2594
  },
  {
    "id": "catalog-36",
    "name": "كابل نحاس مسلح 3x95+50",
    "category": "كابلات نحاس ضغط منخفض CU/XLPE/PVC 0.6/1KV",
    "price": 3505
  },
  {
    "id": "catalog-37",
    "name": "كابل نحاس ترمو 3x95+50",
    "category": "كابلات نحاس ضغط منخفض CU/XLPE/PVC 0.6/1KV",
    "price": 3366
  },
  {
    "id": "catalog-38",
    "name": "كابل نحاس مسلح 3x120+70",
    "category": "كابلات نحاس ضغط منخفض CU/XLPE/PVC 0.6/1KV",
    "price": 4475
  },
  {
    "id": "catalog-39",
    "name": "كابل نحاس ترمو 3x120+70",
    "category": "كابلات نحاس ضغط منخفض CU/XLPE/PVC 0.6/1KV",
    "price": 4277
  },
  {
    "id": "catalog-40",
    "name": "كابل نحاس مسلح 3x150+70",
    "category": "كابلات نحاس ضغط منخفض CU/XLPE/PVC 0.6/1KV",
    "price": 5346
  },
  {
    "id": "catalog-41",
    "name": "كابل نحاس ترمو 3x150+70",
    "category": "كابلات نحاس ضغط منخفض CU/XLPE/PVC 0.6/1KV",
    "price": 5148
  },
  {
    "id": "catalog-42",
    "name": "كابل نحاس مسلح 3x185+95",
    "category": "كابلات نحاس ضغط منخفض CU/XLPE/PVC 0.6/1KV",
    "price": 7128
  },
  {
    "id": "catalog-43",
    "name": "كابل نحاس ترمو 3x185+95",
    "category": "كابلات نحاس ضغط منخفض CU/XLPE/PVC 0.6/1KV",
    "price": 6902
  },
  {
    "id": "catalog-44",
    "name": "كابل نحاس مسلح 3x240+120",
    "category": "كابلات نحاس ضغط منخفض CU/XLPE/PVC 0.6/1KV",
    "price": 9148
  },
  {
    "id": "catalog-45",
    "name": "كابل نحاس ترمو 3x240+120",
    "category": "كابلات نحاس ضغط منخفض CU/XLPE/PVC 0.6/1KV",
    "price": 8965
  },
  {
    "id": "catalog-46",
    "name": "كابل نحاس مسلح 3x300+150",
    "category": "كابلات نحاس ضغط منخفض CU/XLPE/PVC 0.6/1KV",
    "price": 11484
  },
  {
    "id": "catalog-47",
    "name": "كابل نحاس ترمو 3x300+150",
    "category": "كابلات نحاس ضغط منخفض CU/XLPE/PVC 0.6/1KV",
    "price": 11155
  },
  {
    "id": "catalog-48",
    "name": "كابل نحاس ترمو شعر 16x2",
    "category": "كابلات نحاس ترمو شعر CU/PVC/PVC 0.6/1KV",
    "price": 329
  },
  {
    "id": "catalog-49",
    "name": "كابل نحاس ترمو شعر 16x3",
    "category": "كابلات نحاس ترمو شعر CU/PVC/PVC 0.6/1KV",
    "price": 456
  },
  {
    "id": "catalog-50",
    "name": "كابل نحاس ترمو شعر 16x4",
    "category": "كابلات نحاس ترمو شعر CU/PVC/PVC 0.6/1KV",
    "price": 614
  },
  {
    "id": "catalog-51",
    "name": "كابل نحاس ترمو شعر 25x4",
    "category": "كابلات نحاس ترمو شعر CU/PVC/PVC 0.6/1KV",
    "price": 1090
  },
  {
    "id": "catalog-52",
    "name": "كابل نحاس ترمو شعر 35x4",
    "category": "كابلات نحاس ترمو شعر CU/PVC/PVC 0.6/1KV",
    "price": 1505
  },
  {
    "id": "catalog-53",
    "name": "كابل نحاس ترمو شعر 50x4",
    "category": "كابلات نحاس ترمو شعر CU/PVC/PVC 0.6/1KV",
    "price": 2020
  },
  {
    "id": "catalog-54",
    "name": "كابل نحاس ترمو شعر 70x4",
    "category": "كابلات نحاس ترمو شعر CU/PVC/PVC 0.6/1KV",
    "price": 2970
  },
  {
    "id": "catalog-55",
    "name": "كابل نحاس ترمو شعر 95x4",
    "category": "كابلات نحاس ترمو شعر CU/PVC/PVC 0.6/1KV",
    "price": 3960
  },
  {
    "id": "catalog-56",
    "name": "كابل نحاس ترمو شعر 120x4",
    "category": "كابلات نحاس ترمو شعر CU/PVC/PVC 0.6/1KV",
    "price": 4831
  },
  {
    "id": "catalog-57",
    "name": "كابل نحاس ترمو شعر 150x4",
    "category": "كابلات نحاس ترمو شعر CU/PVC/PVC 0.6/1KV",
    "price": 5702
  },
  {
    "id": "catalog-58",
    "name": "كابل نحاس ترمو شعر 185x4",
    "category": "كابلات نحاس ترمو شعر CU/PVC/PVC 0.6/1KV",
    "price": 7366
  },
  {
    "id": "catalog-59",
    "name": "كابل نحاس ترمو شعر 240x4",
    "category": "كابلات نحاس ترمو شعر CU/PVC/PVC 0.6/1KV",
    "price": 9504
  },
  {
    "id": "catalog-60",
    "name": "كابل نحاس ترمو شعر 300x4",
    "category": "كابلات نحاس ترمو شعر CU/PVC/PVC 0.6/1KV",
    "price": 11880
  },
  {
    "id": "catalog-61",
    "name": "كابل نحاس ترمو شعر 2x5",
    "category": "كابلات نحاس ترمو شعر CU/PVC/PVC 0.6/1KV",
    "price": 139
  },
  {
    "id": "catalog-62",
    "name": "كابل نحاس ترمو شعر 2x7",
    "category": "كابلات نحاس ترمو شعر CU/PVC/PVC 0.6/1KV",
    "price": 198
  },
  {
    "id": "catalog-63",
    "name": "كابل نحاس ترمو شعر 4x5",
    "category": "كابلات نحاس ترمو شعر CU/PVC/PVC 0.6/1KV",
    "price": 238
  },
  {
    "id": "catalog-64",
    "name": "كابل نحاس ترمو شعر 6x5",
    "category": "كابلات نحاس ترمو شعر CU/PVC/PVC 0.6/1KV",
    "price": 337
  },
  {
    "id": "catalog-65",
    "name": "كابل نحاس ترمو شعر 10x5",
    "category": "كابلات نحاس ترمو شعر CU/PVC/PVC 0.6/1KV",
    "price": 594
  },
  {
    "id": "catalog-66",
    "name": "كابل نحاس ترمو شعر 16x5",
    "category": "كابلات نحاس ترمو شعر CU/PVC/PVC 0.6/1KV",
    "price": 792
  },
  {
    "id": "catalog-67",
    "name": "كابل نحاس ترمو شعر 1x2",
    "category": "كابلات نحاس ترمو شعر CU/PVC/PVC 0.6/1KV",
    "price": 1944
  },
  {
    "id": "catalog-68",
    "name": "كابل نحاس ترمو شعر 1.5x2",
    "category": "كابلات نحاس ترمو شعر CU/PVC/PVC 0.6/1KV",
    "price": 4258
  },
  {
    "id": "catalog-69",
    "name": "كابل نحاس ترمو شعر 1x3",
    "category": "كابلات نحاس ترمو شعر CU/PVC/PVC 0.6/1KV",
    "price": 3872
  },
  {
    "id": "catalog-70",
    "name": "كابل نحاس ترمو شعر 1x4",
    "category": "كابلات نحاس ترمو شعر CU/PVC/PVC 0.6/1KV",
    "price": 5017
  },
  {
    "id": "catalog-71",
    "name": "كابل نحاس ترمو شعر 2x2",
    "category": "كابلات نحاس ترمو شعر CU/PVC/PVC 0.6/1KV",
    "price": 3519
  },
  {
    "id": "catalog-72",
    "name": "كابل نحاس ترمو شعر 2x3",
    "category": "كابلات نحاس ترمو شعر CU/PVC/PVC 0.6/1KV",
    "price": 5202
  },
  {
    "id": "catalog-73",
    "name": "كابل نحاس ترمو شعر 2x4",
    "category": "كابلات نحاس ترمو شعر CU/PVC/PVC 0.6/1KV",
    "price": 6813
  },
  {
    "id": "catalog-74",
    "name": "كابل نحاس ترمو شعر 3x2",
    "category": "كابلات نحاس ترمو شعر CU/PVC/PVC 0.6/1KV",
    "price": 7207
  },
  {
    "id": "catalog-75",
    "name": "كابل نحاس ترمو شعر 3x3",
    "category": "كابلات نحاس ترمو شعر CU/PVC/PVC 0.6/1KV",
    "price": 10356
  },
  {
    "id": "catalog-76",
    "name": "كابل نحاس ترمو شعر 3x4",
    "category": "كابلات نحاس ترمو شعر CU/PVC/PVC 0.6/1KV",
    "price": 13326
  },
  {
    "id": "catalog-77",
    "name": "كابل نحاس ترمو شعر 4x2",
    "category": "كابلات نحاس ترمو شعر CU/PVC/PVC 0.6/1KV",
    "price": 9504
  },
  {
    "id": "catalog-78",
    "name": "كابل نحاس ترمو شعر 4x3",
    "category": "كابلات نحاس ترمو شعر CU/PVC/PVC 0.6/1KV",
    "price": 13326
  },
  {
    "id": "catalog-79",
    "name": "كابل نحاس ترمو شعر 4x4",
    "category": "كابلات نحاس ترمو شعر CU/PVC/PVC 0.6/1KV",
    "price": 17820
  },
  {
    "id": "catalog-80",
    "name": "كابل نحاس ترمو شعر 6x2",
    "category": "كابلات نحاس ترمو شعر CU/PVC/PVC 0.6/1KV",
    "price": 9774
  },
  {
    "id": "catalog-81",
    "name": "كابل نحاس ترمو شعر 6x3",
    "category": "كابلات نحاس ترمو شعر CU/PVC/PVC 0.6/1KV",
    "price": 18672
  },
  {
    "id": "catalog-82",
    "name": "كابل نحاس ترمو شعر 6x4",
    "category": "كابلات نحاس ترمو شعر CU/PVC/PVC 0.6/1KV",
    "price": 24948
  },
  {
    "id": "catalog-83",
    "name": "كابل نحاس ترمو شعر 10x2",
    "category": "كابلات نحاس ترمو شعر CU/PVC/PVC 0.6/1KV",
    "price": 227
  },
  {
    "id": "catalog-84",
    "name": "كابل نحاس ترمو شعر 10x3",
    "category": "كابلات نحاس ترمو شعر CU/PVC/PVC 0.6/1KV",
    "price": 317
  },
  {
    "id": "catalog-85",
    "name": "كابل نحاس ترمو شعر 10x4",
    "category": "كابلات نحاس ترمو شعر CU/PVC/PVC 0.6/1KV",
    "price": 436
  },
  {
    "id": "catalog-86",
    "name": "سلك نحاس معزول المدينة 1 مم",
    "category": "أسلاك نحاس معزول CU/PVC 450/750V",
    "price": 822
  },
  {
    "id": "catalog-87",
    "name": "سلك نحاس معزول المدينة 1.5 مم",
    "category": "أسلاك نحاس معزول CU/PVC 450/750V",
    "price": 1253
  },
  {
    "id": "catalog-88",
    "name": "سلك نحاس معزول المدينة 2 مم",
    "category": "أسلاك نحاس معزول CU/PVC 450/750V",
    "price": 1755
  },
  {
    "id": "catalog-89",
    "name": "سلك نحاس معزول المدينة 3 مم",
    "category": "أسلاك نحاس معزول CU/PVC 450/750V",
    "price": 2316
  },
  {
    "id": "catalog-90",
    "name": "سلك نحاس معزول المدينة 4 مم",
    "category": "أسلاك نحاس معزول CU/PVC 450/750V",
    "price": 3035
  },
  {
    "id": "catalog-91",
    "name": "سلك نحاس معزول المدينة 6 مم",
    "category": "أسلاك نحاس معزول CU/PVC 450/750V",
    "price": 4611
  },
  {
    "id": "catalog-92",
    "name": "سلك نحاس معزول المدينة 10 مم",
    "category": "أسلاك نحاس معزول CU/PVC 450/750V",
    "price": 7170
  },
  {
    "id": "catalog-93",
    "name": "سلك نحاس معزول المدينة 16 مم",
    "category": "أسلاك نحاس معزول CU/PVC 450/750V",
    "price": 10860
  },
  {
    "id": "catalog-94",
    "name": "سلك نحاس معزول MG 1 مم",
    "category": "أسلاك نحاس معزول CU/PVC 450/750V",
    "price": 740
  },
  {
    "id": "catalog-95",
    "name": "سلك نحاس معزول MG 1.5 مم",
    "category": "أسلاك نحاس معزول CU/PVC 450/750V",
    "price": 1127
  },
  {
    "id": "catalog-96",
    "name": "سلك نحاس معزول MG 2 مم",
    "category": "أسلاك نحاس معزول CU/PVC 450/750V",
    "price": 1580
  },
  {
    "id": "catalog-97",
    "name": "سلك نحاس معزول MG 3 مم",
    "category": "أسلاك نحاس معزول CU/PVC 450/750V",
    "price": 2084
  },
  {
    "id": "catalog-98",
    "name": "سلك نحاس معزول MG 4 مم",
    "category": "أسلاك نحاس معزول CU/PVC 450/750V",
    "price": 2731
  },
  {
    "id": "catalog-99",
    "name": "سلك نحاس معزول MG 6 مم",
    "category": "أسلاك نحاس معزول CU/PVC 450/750V",
    "price": 4150
  },
  {
    "id": "catalog-100",
    "name": "سلك نحاس معزول MG 10 مم",
    "category": "أسلاك نحاس معزول CU/PVC 450/750V",
    "price": 6453
  },
  {
    "id": "catalog-101",
    "name": "سلك نحاس معزول MG 16 مم",
    "category": "أسلاك نحاس معزول CU/PVC 450/750V",
    "price": 9774
  },
  {
    "id": "catalog-102",
    "name": "سلك نحاس معزول الأقصى 1 مم",
    "category": "أسلاك نحاس معزول CU/PVC 450/750V",
    "price": 1131
  },
  {
    "id": "catalog-103",
    "name": "سلك نحاس معزول الأقصى 1.5 مم",
    "category": "أسلاك نحاس معزول CU/PVC 450/750V",
    "price": 1368
  },
  {
    "id": "catalog-104",
    "name": "سلك نحاس معزول الأقصى 2 مم",
    "category": "أسلاك نحاس معزول CU/PVC 450/750V",
    "price": 1875
  },
  {
    "id": "catalog-105",
    "name": "سلك نحاس معزول الأقصى 3 مم",
    "category": "أسلاك نحاس معزول CU/PVC 450/750V",
    "price": 2634
  },
  {
    "id": "catalog-106",
    "name": "سلك نحاس معزول الأقصى 4 مم",
    "category": "أسلاك نحاس معزول CU/PVC 450/750V",
    "price": 3405
  },
  {
    "id": "catalog-107",
    "name": "سلك نحاس معزول الأقصى 6 مم",
    "category": "أسلاك نحاس معزول CU/PVC 450/750V",
    "price": 5130
  },
  {
    "id": "catalog-108",
    "name": "سلك نحاس معزول الأقصى 10 مم",
    "category": "أسلاك نحاس معزول CU/PVC 450/750V",
    "price": 8379
  },
  {
    "id": "catalog-109",
    "name": "سلك نحاس معزول الأقصى 16 مم",
    "category": "أسلاك نحاس معزول CU/PVC 450/750V",
    "price": 13206
  },
  {
    "id": "catalog-110",
    "name": "سلك نحاس معزول الأقصى 25 مم",
    "category": "أسلاك نحاس معزول CU/PVC 450/750V",
    "price": 22422
  },
  {
    "id": "catalog-111",
    "name": "سلك نحاس معزول الأقصى 35 مم",
    "category": "أسلاك نحاس معزول CU/PVC 450/750V",
    "price": 29502
  },
  {
    "id": "catalog-112",
    "name": "سلك نحاس معزول الأقصى 50 مم",
    "category": "أسلاك نحاس معزول CU/PVC 450/750V",
    "price": 460
  },
  {
    "id": "catalog-113",
    "name": "سلك نحاس معزول الأقصى 70 مم",
    "category": "أسلاك نحاس معزول CU/PVC 450/750V",
    "price": 614
  },
  {
    "id": "catalog-114",
    "name": "سلك نحاس معزول الأقصى 95 مم",
    "category": "أسلاك نحاس معزول CU/PVC 450/750V",
    "price": 863
  },
  {
    "id": "catalog-115",
    "name": "سلك نحاس معزول الأقصى 120 مم",
    "category": "أسلاك نحاس معزول CU/PVC 450/750V",
    "price": 1038
  },
  {
    "id": "catalog-116",
    "name": "سلك نحاس معزول الأقصى 150 مم",
    "category": "أسلاك نحاس معزول CU/PVC 450/750V",
    "price": 1307
  },
  {
    "id": "catalog-117",
    "name": "سلك نحاس معزول الأقصى 185 مم",
    "category": "أسلاك نحاس معزول CU/PVC 450/750V",
    "price": 1584
  },
  {
    "id": "catalog-118",
    "name": "سلك نحاس معزول الأقصى 240 مم",
    "category": "أسلاك نحاس معزول CU/PVC 450/750V",
    "price": 21319
  },
  {
    "id": "catalog-119",
    "name": "سلك نحاس معزول جراند جدة 1 مم",
    "category": "أسلاك نحاس معزول CU/PVC 450/750V",
    "price": 0
  },
  {
    "id": "catalog-120",
    "name": "سلك نحاس معزول جراند جدة 1.5 مم",
    "category": "أسلاك نحاس معزول CU/PVC 450/750V",
    "price": 896
  },
  {
    "id": "catalog-121",
    "name": "سلك نحاس معزول جراند جدة 2 مم",
    "category": "أسلاك نحاس معزول CU/PVC 450/750V",
    "price": 1317
  },
  {
    "id": "catalog-122",
    "name": "سلك نحاس معزول جراند جدة 3 مم",
    "category": "أسلاك نحاس معزول CU/PVC 450/750V",
    "price": 1818
  },
  {
    "id": "catalog-123",
    "name": "سلك نحاس معزول جراند جدة 4 مم",
    "category": "أسلاك نحاس معزول CU/PVC 450/750V",
    "price": 2389
  },
  {
    "id": "catalog-124",
    "name": "سلك نحاس معزول جراند جدة 6 مم",
    "category": "أسلاك نحاس معزول CU/PVC 450/750V",
    "price": 3353
  },
  {
    "id": "catalog-125",
    "name": "سلك نحاس معزول جراند جدة 10 مم",
    "category": "أسلاك نحاس معزول CU/PVC 450/750V",
    "price": 6453
  },
  {
    "id": "catalog-126",
    "name": "سلك نحاس معزول جراند جدة 16 مم",
    "category": "أسلاك نحاس معزول CU/PVC 450/750V",
    "price": 9774
  },
  {
    "id": "catalog-127",
    "name": "سلك نحاس مجدول شعر 0.5x2",
    "category": "سلك نحاس مجدول CU/PVC",
    "price": 472.5
  },
  {
    "id": "catalog-128",
    "name": "سلك نحاس مجدول شعر 1x2",
    "category": "سلك نحاس مجدول CU/PVC",
    "price": 772.5
  },
  {
    "id": "catalog-129",
    "name": "سلك نحاس مجدول شعر 2x2",
    "category": "سلك نحاس مجدول CU/PVC",
    "price": 0
  },
  {
    "id": "catalog-130",
    "name": "كابل نحاس ترمو شعر 1x2 - خفيف",
    "category": "كابلات نحاس ترمو شعر CU/PVC/PVC 0.6/1KV",
    "price": 1020.75
  },
  {
    "id": "catalog-131",
    "name": "كابل نحاس ترمو شعر 2x2 - خفيف",
    "category": "كابلات نحاس ترمو شعر CU/PVC/PVC 0.6/1KV",
    "price": 1752
  },
  {
    "id": "catalog-132",
    "name": "كابل نحاس ترمو شعر 3x2 - خفيف",
    "category": "كابلات نحاس ترمو شعر CU/PVC/PVC 0.6/1KV",
    "price": 2685
  },
  {
    "id": "catalog-133",
    "name": "كابل نحاس ترمو شعر 4x2 - خفيف",
    "category": "كابلات نحاس ترمو شعر CU/PVC/PVC 0.6/1KV",
    "price": 3459
  },
  {
    "id": "catalog-134",
    "name": "كابل نحاس ترمو شعر 6x2 - خفيف",
    "category": "كابلات نحاس ترمو شعر CU/PVC/PVC 0.6/1KV",
    "price": 4740
  },
  {
    "id": "catalog-135",
    "name": "كابل نحاس ترمو شعر 1x2 - المدينة وسط",
    "category": "كابلات نحاس ترمو شعر CU/PVC/PVC 0.6/1KV",
    "price": 1390.5
  },
  {
    "id": "catalog-136",
    "name": "كابل نحاس ترمو شعر 2x2 - المدينة وسط",
    "category": "كابلات نحاس ترمو شعر CU/PVC/PVC 0.6/1KV",
    "price": 2461.5
  },
  {
    "id": "catalog-137",
    "name": "كابل نحاس ترمو شعر 3x2 - المدينة وسط",
    "category": "كابلات نحاس ترمو شعر CU/PVC/PVC 0.6/1KV",
    "price": 3655.5
  },
  {
    "id": "catalog-138",
    "name": "كابل نحاس ترمو شعر 4x2 - المدينة وسط",
    "category": "كابلات نحاس ترمو شعر CU/PVC/PVC 0.6/1KV",
    "price": 4708.5
  },
  {
    "id": "catalog-139",
    "name": "كابل نحاس ترمو شعر 6x2 - المدينة وسط",
    "category": "كابلات نحاس ترمو شعر CU/PVC/PVC 0.6/1KV",
    "price": 6936
  }
]$new_catalog_json$::jsonb;
  v_old_catalog jsonb := $old_catalog_json$[{"id":"000a9354-c534-4f4a-8457-3347333b5991","name":"لاكور 40 مم","category":"إكسسوارات، علب، وجلب","price":10,"updated_at":"2026-11-19T14:54:42.15577+00:00"},{"id":"00e6e229-f8e0-4dc6-a81e-41d7304e9c0d","name":"فلكسبل حراري 40 مم (وسط 25 متر)","category":"فلكسبل حراري","price":410,"updated_at":"2026-11-19T14:54:42.15577+00:00"},{"id":"03e22bc0-db3d-4f81-81a9-e42f4b937e74","name":"بواط 10×10 (شعبي)","category":"بواطات","price":10.5,"updated_at":"2026-11-19T14:54:42.15577+00:00"},{"id":"049ba06c-ee02-4815-9c13-031ff8823f50","name":"علبة لجراند 7×7","category":"إكسسوارات، علب، وجلب","price":7.5,"updated_at":"2026-11-19T14:54:42.15577+00:00"},{"id":"0687d7ed-929a-433c-af78-cb741d52a5c3","name":"فلكسبل حراري 14 مم (شعبي 20 متر)","category":"فلكسبل حراري","price":90,"updated_at":"2026-11-19T14:54:42.15577+00:00"},{"id":"073239dc-541c-4e57-baf1-fc4e265433d2","name":"لفة مواسير 50 مم (وسط)","category":"مواسير UPVC","price":630,"updated_at":"2026-11-19T14:54:42.15577+00:00"},{"id":"07929536-8b5e-468d-8147-9b8c40ba5478","name":"لفة مواسير 32 مم (ثقيل)","category":"مواسير UPVC","price":770,"updated_at":"2026-11-19T14:54:42.15577+00:00"},{"id":"07d92313-f468-4d25-9743-9fcb4109ac5b","name":"افيز 32 مم","category":"إكسسوارات، علب، وجلب","price":3,"updated_at":"2026-11-19T14:54:42.15577+00:00"},{"id":"08c8aeb9-c5c6-4617-a401-24c4bbbccfa3","name":"جلاندة 25 مم","category":"إكسسوارات، علب، وجلب","price":4.5,"updated_at":"2026-11-19T14:54:42.15577+00:00"},{"id":"0bf8a892-43ff-4284-8511-728b754882ba","name":"علبة بيت الهندسة 7×14","category":"إكسسوارات، علب، وجلب","price":16.5,"updated_at":"2026-11-19T14:54:42.15577+00:00"},{"id":"0cce7d15-2b12-4ee3-9e8c-a0a5eb3cec7d","name":"بواط 40×45 (درجة أولى AG)","category":"بواطات","price":400,"updated_at":"2026-11-19T14:54:42.15577+00:00"},{"id":"0d98e83a-a1b7-4802-ae64-593a703fa707","name":"لاكور 25 مم","category":"إكسسوارات، علب، وجلب","price":5,"updated_at":"2026-11-19T14:54:42.15577+00:00"},{"id":"0fb3bfe4-9374-4fc4-a659-6e08737b3967","name":"لفة مواسير 40 مم (خفيف)","category":"مواسير UPVC","price":380,"updated_at":"2026-11-19T14:54:42.15577+00:00"},{"id":"131af917-5938-47ab-b1cf-de2333c26a75","name":"فلكسبل حراري 50 مم (وسط 25 متر)","category":"فلكسبل حراري","price":510,"updated_at":"2026-11-19T14:54:42.15577+00:00"},{"id":"1436d881-b90f-484a-a3e9-49c19ff0d6aa","name":"كوع 25 مم","category":"إكسسوارات، علب، وجلب","price":3.5,"updated_at":"2026-11-19T14:54:42.15577+00:00"},{"id":"14d781ca-48e4-4f02-b98b-2cb1497e7cf6","name":"فلكسبل حراري 12 مم (شعبي 20 متر)","category":"فلكسبل حراري","price":80,"updated_at":"2026-11-19T14:54:42.15577+00:00"},{"id":"15afe00b-1ffa-43e3-ac6b-998db14dd41c","name":"علبة ماجيك بيت هندسة 7×10","category":"إكسسوارات، علب، وجلب","price":7.5,"updated_at":"2026-11-19T14:54:42.15577+00:00"},{"id":"175b8a42-8a36-4d0c-8c49-8f747d933c2b","name":"لفة مواسير 20 مم (خفيف)","category":"مواسير UPVC","price":450,"updated_at":"2026-11-19T14:54:42.15577+00:00"},{"id":"183ae70b-e7c6-4f1f-b8f1-e2ade74e7ace","name":"فلكسبل حراري 25 مم (وسط 25 متر)","category":"فلكسبل حراري","price":235,"updated_at":"2026-11-19T14:54:42.15577+00:00"},{"id":"1de0a816-b50b-4be8-9dd7-29c5952c8911","name":"كوع 20 مم","category":"إكسسوارات، علب، وجلب","price":2,"updated_at":"2026-11-19T14:54:42.15577+00:00"},{"id":"1f68e7ce-8cdb-4b0f-8a20-3e797435153e","name":"بواط 30×38 (شعبي)","category":"بواطات","price":165,"updated_at":"2026-11-19T14:54:42.15577+00:00"},{"id":"2010fdcd-9ab0-4522-b974-3993a1ec3ea2","name":"بواط 14×19 (درجة أولى AG)","category":"بواطات","price":60,"updated_at":"2026-11-19T14:54:42.15577+00:00"},{"id":"2504d2e7-3b9e-4779-9808-a521d6e7376e","name":"لفة مواسير 32 مم (خفيف)","category":"مواسير UPVC","price":380,"updated_at":"2026-11-19T14:54:42.15577+00:00"},{"id":"2771aa18-4fd2-4631-8f54-4b64d0637849","name":"بواط 22×30 (درجة أولى AG)","category":"بواطات","price":130,"updated_at":"2026-11-19T14:54:42.15577+00:00"},{"id":"2826b136-f826-4ed8-8da5-8856f3f68317","name":"كرنك 32 مم","category":"إكسسوارات، علب، وجلب","price":11,"updated_at":"2026-11-19T14:54:42.15577+00:00"},{"id":"2880b5ad-4975-49b2-aedc-061e4a7f41e2","name":"علاية بواط حلقة امتداد (علاية)","category":"إكسسوارات، علب، وجلب","price":5.05,"updated_at":"2026-11-19T14:54:42.15577+00:00"},{"id":"29c6439d-fbbc-4af0-879f-0b37ea0840a8","name":"فلكسبل حراري 20 مم (شعبي 20 متر)","category":"فلكسبل حراري","price":140,"updated_at":"2026-11-19T14:54:42.15577+00:00"},{"id":"30fb7c1c-c619-4baf-9def-2dc6353eaecc","name":"فلكسبل حراري 32 مم (ثقيل 30 متر)","category":"فلكسبل حراري","price":580,"updated_at":"2026-11-19T14:54:42.15577+00:00"},{"id":"31e39fdd-0bd4-4daf-80c7-801324fe1a43","name":"بواط 10×15 (شعبي)","category":"بواطات","price":20,"updated_at":"2026-11-19T14:54:42.15577+00:00"},{"id":"3457c40d-d6e2-4ba8-be36-fbc7c4e2a8ae","name":"علبة بيت الهندسة 10×10","category":"إكسسوارات، علب، وجلب","price":18.5,"updated_at":"2026-11-19T14:54:42.15577+00:00"},{"id":"379d2d83-7345-483e-86bd-4123aba116e9","name":"جلاندة 50 مم","category":"إكسسوارات، علب، وجلب","price":12.25,"updated_at":"2026-11-19T14:54:42.15577+00:00"},{"id":"37c19c68-5d2b-46e7-ad34-b10274789468","name":"فلكسبل حراري 50 مم (ثقيل 30 متر)","category":"فلكسبل حراري","price":900,"updated_at":"2026-11-19T14:54:42.15577+00:00"},{"id":"383c7249-2045-4f88-b08d-4f662f0e5894","name":"لفة مواسير 25 مم (خفيف)","category":"مواسير UPVC","price":380,"updated_at":"2026-11-19T14:54:42.15577+00:00"},{"id":"39a800cb-091c-4454-8219-66e7503592ef","name":"افيز 50 مم","category":"إكسسوارات، علب، وجلب","price":5,"updated_at":"2026-11-19T14:54:42.15577+00:00"},{"id":"3c0de143-c373-44d9-850d-decd0e2f06e1","name":"فلكسبل حراري 16 مم (ثقيل 30 متر)","category":"فلكسبل حراري","price":280,"updated_at":"2026-11-19T14:54:42.15577+00:00"},{"id":"48ed5c80-8083-4e73-b9e5-e7f2afa1d437","name":"بواط 10×15 (درجة أولى AG)","category":"بواطات","price":30,"updated_at":"2026-11-19T14:54:42.15577+00:00"},{"id":"4e124be3-1413-4f62-8b96-e3750d2b997f","name":"افيز 40 مم","category":"إكسسوارات، علب، وجلب","price":4,"updated_at":"2026-11-19T14:54:42.15577+00:00"},{"id":"5b8ad47f-4b13-4e19-8565-b5be37b7e393","name":"لفة مواسير 25 مم (وسط)","category":"مواسير UPVC","price":700,"updated_at":"2026-11-19T14:54:42.15577+00:00"},{"id":"63e47729-965a-4731-8339-fcc17daf05cf","name":"بواط 20 مم حروف (H / Y / U)","category":"إكسسوارات، علب، وجلب","price":9,"updated_at":"2026-11-19T14:54:42.15577+00:00"},{"id":"6578c4c1-37e4-4e8d-bfd3-ad1c8bc25407","name":"لاكور 50 مم","category":"إكسسوارات، علب، وجلب","price":11.5,"updated_at":"2026-11-19T14:54:42.15577+00:00"},{"id":"67a8cad3-252c-40a3-bd6e-56a35da9ae10","name":"جلبة 32 مم","category":"إكسسوارات، علب، وجلب","price":3,"updated_at":"2026-11-19T14:54:42.15577+00:00"},{"id":"6be01be2-b7a3-4836-aad4-0fbee5e3c275","name":"فلكسبل حراري 25 مم (شعبي 20 متر)","category":"فلكسبل حراري","price":170,"updated_at":"2026-11-19T14:54:42.15577+00:00"},{"id":"6dd034d8-f909-4898-89f7-12c6b4f08927","name":"بواط 10×10 (درجة أولى AG)","category":"بواطات","price":18.5,"updated_at":"2026-11-19T14:54:42.15577+00:00"},{"id":"722499bd-ccb0-4ac7-98a9-63d96fdde6d8","name":"كوع زاوية 25 مم","category":"إكسسوارات، علب، وجلب","price":2.25,"updated_at":"2026-11-19T14:54:42.15577+00:00"},{"id":"72bc9707-f20d-44fc-b542-5ff49f6b60a4","name":"بواط 19×24 (شعبي)","category":"بواطات","price":55,"updated_at":"2026-11-19T14:54:42.15577+00:00"},{"id":"769f4a0e-eaf1-453c-a5f8-9bcc279f46b8","name":"كوع 32 مم","category":"إكسسوارات، علب، وجلب","price":8,"updated_at":"2026-11-19T14:54:42.15577+00:00"},{"id":"77c89ac7-a595-425f-b106-2d50ebafdf43","name":"بواط 20 مم (1 : 4)","category":"إكسسوارات، علب، وجلب","price":5.75,"updated_at":"2026-11-19T14:54:42.15577+00:00"},{"id":"7904f234-bd08-416e-b6eb-c4086114f0f4","name":"جلبة 20 مم","category":"إكسسوارات، علب، وجلب","price":1.25,"updated_at":"2026-11-19T14:54:42.15577+00:00"},{"id":"7a5e5bab-a27e-4efe-9bd4-4e0627217fd5","name":"بواط 25 مم حروف (H / Y / U)","category":"إكسسوارات، علب، وجلب","price":9.5,"updated_at":"2026-11-19T14:54:42.15577+00:00"},{"id":"7cc56802-9de0-4ec6-8cc1-986a1320e927","name":"جلاندة 40 مم","category":"إكسسوارات، علب، وجلب","price":10.25,"updated_at":"2026-11-19T14:54:42.15577+00:00"},{"id":"7ed239a5-ff4c-4ef7-8669-567ea8510809","name":"سوستة تكريب 32 مم","category":"إكسسوارات، علب، وجلب","price":190,"updated_at":"2026-11-19T14:54:42.15577+00:00"},{"id":"8035efd2-d057-4fd9-9212-0172ab980e72","name":"لفة مواسير 50 مم (خفيف)","category":"مواسير UPVC","price":325,"updated_at":"2026-11-19T14:54:42.15577+00:00"},{"id":"83b0c300-46ed-49d9-bc96-1fb6a64ac756","name":"علبة لجراند 7×14","category":"إكسسوارات، علب، وجلب","price":10,"updated_at":"2026-11-19T14:54:42.15577+00:00"},{"id":"85734a3a-5265-4797-869a-3049eaebccb4","name":"علبة بيت الهندسة 7×7","category":"إكسسوارات، علب، وجلب","price":10,"updated_at":"2026-11-19T14:54:42.15577+00:00"},{"id":"85753d5a-197f-4b19-ae82-e978007ca14c","name":"فلكسبل حراري 25 مم (ثقيل 30 متر)","category":"فلكسبل حراري","price":430,"updated_at":"2026-11-19T14:54:42.15577+00:00"},{"id":"86163914-0762-48d2-9dcb-584f0c437ff8","name":"بواط 22×30 (شعبي)","category":"بواطات","price":95,"updated_at":"2026-11-19T14:54:42.15577+00:00"},{"id":"87b393b7-5e23-44a0-89f4-96132487b19f","name":"جلبة 40 مم","category":"إكسسوارات، علب، وجلب","price":5.25,"updated_at":"2026-11-19T14:54:42.15577+00:00"},{"id":"89559764-b967-4939-b709-05ae76ced31d","name":"جلاندة 20 مم","category":"إكسسوارات، علب، وجلب","price":3.5,"updated_at":"2026-11-19T14:54:42.15577+00:00"},{"id":"8b0f3c0c-3998-4ec8-ac1c-f5df1921d47f","name":"لفة مواسير 40 مم (وسط)","category":"مواسير UPVC","price":700,"updated_at":"2026-11-19T14:54:42.15577+00:00"},{"id":"907011e5-e6be-4809-b7b7-892d1a171f6a","name":"فلكسبل حراري 16 مم (شعبي 20 متر)","category":"فلكسبل حراري","price":100,"updated_at":"2026-11-19T14:54:42.15577+00:00"},{"id":"928ddd28-2123-41a1-a687-475a5f897e03","name":"جلاندة 32 مم","category":"إكسسوارات، علب، وجلب","price":8.75,"updated_at":"2026-11-19T14:54:42.15577+00:00"},{"id":"93fe565f-e188-437c-94d6-0ed4806b8044","name":"فلكسبل حراري 32 مم (شعبي 20 متر)","category":"فلكسبل حراري","price":230,"updated_at":"2026-11-19T14:54:42.15577+00:00"},{"id":"999878bf-1662-4818-b91b-f4173d6275f4","name":"كرنك 25 مم","category":"إكسسوارات، علب، وجلب","price":6,"updated_at":"2026-11-19T14:54:42.15577+00:00"},{"id":"9a447120-fbb4-489a-9f19-15b14200bce1","name":"لاكور 20 مم","category":"إكسسوارات، علب، وجلب","price":3.5,"updated_at":"2026-11-19T14:54:42.15577+00:00"},{"id":"9b0b633f-f805-4abd-9536-9b8ae8219570","name":"جلبة 25 مم","category":"إكسسوارات، علب، وجلب","price":1.5,"updated_at":"2026-11-19T14:54:42.15577+00:00"},{"id":"a66f508f-1c49-4128-9acf-36e3e2c65354","name":"كوع حقن 20 مم","category":"إكسسوارات، علب، وجلب","price":3,"updated_at":"2026-11-19T14:54:42.15577+00:00"},{"id":"a8ef84d3-5c30-40d2-bed5-c0f140019e5c","name":"سوستة تكريب 25 مم","category":"إكسسوارات، علب، وجلب","price":140,"updated_at":"2026-11-19T14:54:42.15577+00:00"},{"id":"aa10cc2a-94c7-4ef7-b427-b64c9c861ad8","name":"لفة مواسير 25 مم (ثقيل)","category":"مواسير UPVC","price":840,"updated_at":"2026-11-19T14:54:42.15577+00:00"},{"id":"aa1557c4-8182-4fb7-a1ee-13a3093a4265","name":"كوع زاوية 20 مم","category":"إكسسوارات، علب، وجلب","price":2,"updated_at":"2026-11-19T14:54:42.15577+00:00"},{"id":"aead53d7-22b8-46bf-86a5-7165ce81cc1a","name":"كوع 40 مم","category":"إكسسوارات، علب، وجلب","price":12.5,"updated_at":"2026-11-19T14:54:42.15577+00:00"},{"id":"b084f94f-a2db-464f-82b0-82ee41e21d74","name":"فلكسبل حراري 32 مم (وسط 25 متر)","category":"فلكسبل حراري","price":310,"updated_at":"2026-11-19T14:54:42.15577+00:00"},{"id":"b436314e-f68e-4697-8d81-d567c860bc0e","name":"علبة لجراند 7×10","category":"إكسسوارات، علب، وجلب","price":8.5,"updated_at":"2026-11-19T14:54:42.15577+00:00"},{"id":"b6c173e8-889e-4882-8db3-52b33adb9121","name":"فلكسبل حراري 20 مم (ثقيل 30 متر)","category":"فلكسبل حراري","price":330,"updated_at":"2026-11-19T14:54:42.15577+00:00"},{"id":"b9971d51-e15c-4745-8289-d4e286dc09b5","name":"جلبة 50 مم","category":"إكسسوارات، علب، وجلب","price":7,"updated_at":"2026-11-19T14:54:42.15577+00:00"},{"id":"baa114c8-f09a-49ab-a5af-52ec1e00a828","name":"لفة مواسير 40 مم (ثقيل)","category":"مواسير UPVC","price":770,"updated_at":"2026-11-19T14:54:42.15577+00:00"},{"id":"bdf5247d-2336-487e-af4b-e75a77cdd87b","name":"فلكسبل حراري 12 مم (وسط 25 متر)","category":"فلكسبل حراري","price":115,"updated_at":"2026-11-19T14:54:42.15577+00:00"},{"id":"c1038a1b-1b92-43eb-b4d4-aff1979f6a46","name":"علبة ماجيك خارج 7×10","category":"إكسسوارات، علب، وجلب","price":10,"updated_at":"2026-11-19T14:54:42.15577+00:00"},{"id":"c7da5e8e-b5fb-4a0c-9f0f-e2d51265d9d0","name":"كوع حقن 25 مم","category":"إكسسوارات، علب، وجلب","price":5,"updated_at":"2026-11-19T14:54:42.15577+00:00"},{"id":"d4ba949a-f9bf-4e1f-b12d-7e84398b64d4","name":"كوع 50 مم","category":"إكسسوارات، علب، وجلب","price":22,"updated_at":"2026-11-19T14:54:42.15577+00:00"},{"id":"db35523c-a53b-4aa1-ab01-94b911ed1565","name":"لفة مواسير 20 مم (ثقيل)","category":"مواسير UPVC","price":910,"updated_at":"2026-11-19T14:54:42.15577+00:00"},{"id":"dbbb16a3-8b94-4772-a435-f28f20809655","name":"لفة مواسير 32 مم (وسط)","category":"مواسير UPVC","price":700,"updated_at":"2026-11-19T14:54:42.15577+00:00"},{"id":"dbd95fe7-49f4-4c58-8df8-9fc1f7d08b67","name":"فلكسبل حراري 16 مم (وسط 25 متر)","category":"فلكسبل حراري","price":155,"updated_at":"2026-11-19T14:54:42.15577+00:00"},{"id":"dbe8c5e1-aed9-4d32-96cd-1e86e4ba8992","name":"فلكسبل حراري 50 مم (شعبي 20 متر)","category":"فلكسبل حراري","price":420,"updated_at":"2026-11-19T14:54:42.15577+00:00"},{"id":"de77ce22-397c-40b5-85ac-e71b4d7f8536","name":"فلكسبل حراري 40 مم (شعبي 20 متر)","category":"فلكسبل حراري","price":320,"updated_at":"2026-11-19T14:54:42.15577+00:00"},{"id":"e12a6161-dfc5-49ad-b034-d45b6f95ac8e","name":"جلاندة 16 مم","category":"إكسسوارات، علب، وجلب","price":2.4,"updated_at":"2026-11-19T14:54:42.15577+00:00"},{"id":"e40ffe9c-7e7a-4a1d-94d9-0ba4386e1991","name":"لفة مواسير 50 مم (ثقيل)","category":"مواسير UPVC","price":700,"updated_at":"2026-11-19T14:54:42.15577+00:00"},{"id":"e771d908-4371-42ed-b9a8-a41e977a8245","name":"فلكسبل حراري 12 مم (ثقيل 30 متر)","category":"فلكسبل حراري","price":210,"updated_at":"2026-11-19T14:54:42.15577+00:00"},{"id":"e93d2c2a-bb0f-41a5-9295-917f30e5393e","name":"بواط 19×24 (درجة أولى AG)","category":"بواطات","price":85,"updated_at":"2026-11-19T14:54:42.15577+00:00"},{"id":"ea7c6a1b-5291-4e89-9e09-d5ad626ef6ec","name":"سوستة تكريب 20 مم","category":"إكسسوارات، علب، وجلب","price":120,"updated_at":"2026-11-19T14:54:42.15577+00:00"},{"id":"ecf22df7-53f1-4138-ad39-73d003b5bba0","name":"لاكور 32 مم","category":"إكسسوارات، علب، وجلب","price":6.5,"updated_at":"2026-11-19T14:54:42.15577+00:00"},{"id":"eff0e7df-fd93-4053-9d27-e6be67d20fe5","name":"لفة مواسير 20 مم (وسط)","category":"مواسير UPVC","price":770,"updated_at":"2026-11-19T14:54:42.15577+00:00"},{"id":"f057c3ca-3988-40a8-b32f-cdacd3e49124","name":"بواط 25 مم (1 : 4)","category":"إكسسوارات، علب، وجلب","price":6.25,"updated_at":"2026-11-19T14:54:42.15577+00:00"},{"id":"f1a1cdc4-5406-4ebe-8704-98889e812f41","name":"غطاء بواط","category":"إكسسوارات، علب، وجلب","price":1.6,"updated_at":"2026-11-19T14:54:42.15577+00:00"},{"id":"f414a172-2753-4c91-9ef8-d673f10d93fd","name":"فلكسبل حراري 40 مم (ثقيل 30 متر)","category":"فلكسبل حراري","price":680,"updated_at":"2026-11-19T14:54:42.15577+00:00"},{"id":"f71c33e1-0c97-4d5f-b2f4-2898bc5427e6","name":"فلكسبل حراري 20 مم (وسط 25 متر)","category":"فلكسبل حراري","price":215,"updated_at":"2026-11-19T14:54:42.15577+00:00"},{"id":"f7ea8f41-fbba-4efe-a97e-0a52e1b21169","name":"فلكسبل حراري 14 مم (ثقيل 30 متر)","category":"فلكسبل حراري","price":235,"updated_at":"2026-11-19T14:54:42.15577+00:00"},{"id":"f81953bc-506b-477d-838d-c6b6b908e10c","name":"فلكسبل حراري 14 مم (وسط 25 متر)","category":"فلكسبل حراري","price":135,"updated_at":"2026-11-19T14:54:42.15577+00:00"},{"id":"fcc64bfb-2ded-4a39-a536-7595fc372c69","name":"بواط 14×19 (شعبي)","category":"بواطات","price":40,"updated_at":"2026-11-19T14:54:42.15577+00:00"},{"id":"fdd291b3-e905-4c17-b773-37c9e0218a2d","name":"بواط 30×38 (درجة أولى AG)","category":"بواطات","price":240,"updated_at":"2026-11-19T14:54:42.15577+00:00"},{"id":"fe31581d-f7dd-4381-9675-270cfd4713a3","name":"كرنك 20 مم","category":"إكسسوارات، علب، وجلب","price":5,"updated_at":"2026-11-19T14:54:42.15577+00:00"}]$old_catalog_json$::jsonb;
  v_count bigint;
  v_zero_count bigint;
  v_timestamp_count bigint;
  v_inserted bigint;
BEGIN
  IF jsonb_typeof(v_new_catalog) IS DISTINCT FROM 'array'
     OR jsonb_array_length(v_new_catalog) <> 139 THEN
    RAISE EXCEPTION 'New catalog JSON must contain exactly 139 products.';
  END IF;
  IF jsonb_typeof(v_old_catalog) IS DISTINCT FROM 'array'
     OR jsonb_array_length(v_old_catalog) <> 100 THEN
    RAISE EXCEPTION 'Supabase backup JSON must contain exactly 100 products.';
  END IF;

  CREATE TEMP TABLE catalog_new_stage (
    source_id text NOT NULL, name text NOT NULL, category text NOT NULL,
    price numeric NOT NULL, updated_at timestamptz
  ) ON COMMIT DROP;
  INSERT INTO catalog_new_stage (source_id, name, category, price, updated_at)
  SELECT source_row.id, source_row.name, source_row.category,
         source_row.price, source_row."updatedAt"
  FROM jsonb_to_recordset(v_new_catalog) AS source_row(
    id text, name text, category text, price numeric, "updatedAt" timestamptz
  );

  CREATE TEMP TABLE catalog_old_stage (
    source_id text NOT NULL, name text NOT NULL, category text NOT NULL,
    price numeric NOT NULL, updated_at timestamptz NOT NULL
  ) ON COMMIT DROP;
  INSERT INTO catalog_old_stage (source_id, name, category, price, updated_at)
  SELECT backup_row.id, backup_row.name, backup_row.category,
         backup_row.price, backup_row.updated_at
  FROM jsonb_to_recordset(v_old_catalog) AS backup_row(
    id text, name text, category text, price numeric, updated_at timestamptz
  );

  SELECT count(*), count(*) FILTER (WHERE price = 0),
         count(*) FILTER (WHERE updated_at IS NOT NULL)
    INTO v_count, v_zero_count, v_timestamp_count FROM catalog_new_stage;
  IF v_count <> 139 OR v_zero_count <> 11 OR v_timestamp_count <> 21 THEN
    RAISE EXCEPTION 'New catalog validation failed: rows %, zero prices %, updatedAt values %.', v_count, v_zero_count, v_timestamp_count;
  END IF;
  IF EXISTS (SELECT 1 FROM catalog_new_stage WHERE price < 0 OR name = '' OR category = '')
     OR EXISTS (SELECT source_id FROM catalog_new_stage GROUP BY source_id HAVING count(*) > 1)
     OR EXISTS (SELECT name FROM catalog_new_stage GROUP BY name HAVING count(*) > 1) THEN
    RAISE EXCEPTION 'New catalog contains invalid values or duplicate product identity.';
  END IF;

  SELECT count(*) INTO v_count FROM catalog_old_stage;
  IF v_count <> 100
     OR EXISTS (SELECT source_id FROM catalog_old_stage GROUP BY source_id HAVING count(*) > 1)
     OR EXISTS (SELECT name FROM catalog_old_stage GROUP BY name HAVING count(*) > 1) THEN
    RAISE EXCEPTION 'Supabase backup validation failed.';
  END IF;
  SELECT count(*) INTO v_count FROM public.products;
  IF v_count <> 100 THEN
    RAISE EXCEPTION 'Expected 100 current products, found %. No replacement performed.', v_count;
  END IF;

  IF EXISTS (
    WITH missing AS (
      SELECT source_id, name, category, price, updated_at FROM catalog_old_stage
      EXCEPT ALL
      SELECT id::text, name, category, price, updated_at FROM public.products
    ), unexpected AS (
      SELECT id::text, name, category, price, updated_at FROM public.products
      EXCEPT ALL
      SELECT source_id, name, category, price, updated_at FROM catalog_old_stage
    )
    SELECT 1 FROM missing UNION ALL SELECT 1 FROM unexpected
  ) THEN
    RAISE EXCEPTION 'Live products differ from the Supabase backup. No replacement performed.';
  END IF;

  IF EXISTS (
    SELECT 1 FROM pg_constraint AS fk
    WHERE fk.contype = 'f'
      AND (fk.conrelid = 'public.products'::regclass OR fk.confrelid = 'public.products'::regclass)
  ) THEN
    RAISE EXCEPTION 'A foreign key involving public.products was found. No products were deleted.';
  END IF;

  DELETE FROM public.products;
  INSERT INTO public.products (id, name, category, price, updated_at)
  SELECT gen_random_uuid(), name, category, price, COALESCE(updated_at, now())
  FROM catalog_new_stage ORDER BY source_id;
  GET DIAGNOSTICS v_inserted = ROW_COUNT;
  IF v_inserted <> 139 THEN
    RAISE EXCEPTION 'Expected to insert 139 products, inserted %.', v_inserted;
  END IF;

  SELECT count(*), count(*) FILTER (WHERE price = 0)
    INTO v_count, v_zero_count FROM public.products;
  IF v_count <> 139 OR v_zero_count <> 11 THEN
    RAISE EXCEPTION 'Post-import count check failed: rows %, zero prices %.', v_count, v_zero_count;
  END IF;
  IF EXISTS (SELECT name FROM public.products GROUP BY name HAVING count(*) > 1)
     OR EXISTS (SELECT id FROM public.products GROUP BY id HAVING count(*) > 1) THEN
    RAISE EXCEPTION 'Duplicate product names or IDs found after import.';
  END IF;
  IF EXISTS (
    SELECT 1 FROM catalog_new_stage AS expected
    LEFT JOIN public.products AS actual ON actual.name = expected.name
    WHERE actual.id IS NULL
       OR actual.category IS DISTINCT FROM expected.category
       OR actual.price IS DISTINCT FROM expected.price
       OR actual.updated_at IS DISTINCT FROM COALESCE(expected.updated_at, now())
  ) THEN
    RAISE EXCEPTION 'Post-import product data does not exactly match the approved catalog.';
  END IF;

  RAISE NOTICE 'Prechecks passed; inserted 139 products, including all 11 zero-price products. Data matches the approved JSON.';
END
$replace_products$;

COMMIT;
