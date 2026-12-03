-- Proposed SELECT-only verifier. This is separate from verify_product_sale_unit.sql and does not replace it.
-- Run after the Migration. It compares live product data to the pre-migration JSON snapshot embedded below.
SELECT check_name, result, details
FROM (
  WITH expected_products(id,name,category,price,updated_at,sale_unit) AS (
    VALUES
    ('03c50ef0-3c0e-4018-b897-dff0b7d1e7a6'::uuid, 'كابل نحاس ترمو 3x240+120', 'كابلات نحاس ضغط منخفض CU/XLPE/PVC 0.6/1KV', 8965::numeric, '2026-12-03T16:00:10.739136+00:00'::timestamptz, 'meter'),
    ('04fa1924-299a-4b81-9f85-93ca0fad7ed8'::uuid, 'كابل نحاس ترمو شعر 1x3', 'كابلات نحاس ترمو شعر CU/PVC/PVC 0.6/1KV', 3872::numeric, '2026-12-03T16:00:10.739136+00:00'::timestamptz, 'roll'),
    ('057923fa-02ef-4b6e-9894-6daa77b7721b'::uuid, 'سلك نحاس مجدول شعر 0.5x2', 'سلك نحاس مجدول CU/PVC', 472.5::numeric, '2026-12-03T16:00:10.739136+00:00'::timestamptz, 'roll'),
    ('069481a4-9b08-4b32-acc4-adeecd943d63'::uuid, 'كابل نحاس ترمو شعر 6x2', 'كابلات نحاس ترمو شعر CU/PVC/PVC 0.6/1KV', 9774::numeric, '2026-12-03T16:00:10.739136+00:00'::timestamptz, 'roll'),
    ('0808bbc0-fafa-4b36-b9d3-07064576b7af'::uuid, 'كابل نحاس مسلح 4x10', 'كابلات نحاس ضغط منخفض CU/XLPE/PVC 0.6/1KV', 463::numeric, '2026-12-03T16:00:10.739136+00:00'::timestamptz, 'meter'),
    ('0c878926-6cad-4112-82d5-1aaf1dde53ca'::uuid, 'كابل نحاس مسلح 4x25', 'كابلات نحاس ضغط منخفض CU/XLPE/PVC 0.6/1KV', 1129::numeric, '2026-12-03T16:00:10.739136+00:00'::timestamptz, 'meter'),
    ('1351ba5b-97a8-465b-bb5c-7ca1af9c8074'::uuid, 'كابل نحاس ترمو شعر 2x5', 'كابلات نحاس ترمو شعر CU/PVC/PVC 0.6/1KV', 139::numeric, '2026-12-03T16:00:10.739136+00:00'::timestamptz, 'roll'),
    ('138a16fc-d1dd-4c23-8362-6fe96bda1787'::uuid, 'كابل نحاس ترمو شعر 4x3', 'كابلات نحاس ترمو شعر CU/PVC/PVC 0.6/1KV', 13326::numeric, '2026-12-03T16:00:10.739136+00:00'::timestamptz, 'roll'),
    ('14cd9357-c562-43d0-8b69-948de4d8a4fa'::uuid, 'سلك نحاس معزول MG 6 مم', 'أسلاك نحاس معزول CU/PVC 450/750V', 4150::numeric, '2026-12-03T16:00:10.739136+00:00'::timestamptz, 'roll'),
    ('1b262949-7d69-405c-87f2-c0039553d32f'::uuid, 'كابل ألومنيوم 120 مم - تقيل', 'كابلات ألومنيوم AL/PVC 0.6/1KV', 0::numeric, '2026-12-03T14:16:15.496+00:00'::timestamptz, 'roll'),
    ('1df4c448-0c56-40a3-8f87-10dfee57e67f'::uuid, 'كابل ألومنيوم 35 مم - تقيل', 'كابلات ألومنيوم AL/PVC 0.6/1KV', 2872.99::numeric, '2026-12-03T14:16:15.496+00:00'::timestamptz, 'roll'),
    ('1f9ae79a-ef41-49af-ac41-dc0df80949a7'::uuid, 'كابل نحاس ترمو شعر 2x4', 'كابلات نحاس ترمو شعر CU/PVC/PVC 0.6/1KV', 6813::numeric, '2026-12-03T16:00:10.739136+00:00'::timestamptz, 'roll'),
    ('2188b108-2fab-4b27-b148-657b5066863e'::uuid, 'كابل نحاس ترمو شعر 6x3', 'كابلات نحاس ترمو شعر CU/PVC/PVC 0.6/1KV', 18672::numeric, '2026-12-03T16:00:10.739136+00:00'::timestamptz, 'roll'),
    ('23236d10-ad01-4858-9fc0-47682e4fa167'::uuid, 'سلك نحاس معزول الأقصى 185 مم', 'أسلاك نحاس معزول CU/PVC 450/750V', 1584::numeric, '2026-12-03T16:00:10.739136+00:00'::timestamptz, 'roll'),
    ('23de1d73-2ec9-4282-ad5a-d3c1d33e00ae'::uuid, 'سلك نحاس معزول MG 1.5 مم', 'أسلاك نحاس معزول CU/PVC 450/750V', 1127::numeric, '2026-12-03T16:00:10.739136+00:00'::timestamptz, 'roll'),
    ('247aedaf-f156-4823-845c-3a248f49bc29'::uuid, 'سلك نحاس معزول الأقصى 1.5 مم', 'أسلاك نحاس معزول CU/PVC 450/750V', 1368::numeric, '2026-12-03T16:00:10.739136+00:00'::timestamptz, 'roll'),
    ('291dba74-9fa3-49b1-9e5e-012964e88341'::uuid, 'كابل ألومنيوم 50 مم - خفيف', 'كابلات ألومنيوم AL/PVC 0.6/1KV', 0::numeric, '2026-12-03T14:16:15.496+00:00'::timestamptz, 'roll'),
    ('2a1c5b25-4fb3-4eda-b77a-301d20968ed4'::uuid, 'كابل نحاس ترمو شعر 4x4', 'كابلات نحاس ترمو شعر CU/PVC/PVC 0.6/1KV', 17820::numeric, '2026-12-03T16:00:10.739136+00:00'::timestamptz, 'roll'),
    ('2a35571a-ea4b-44e7-82d6-b0935bace8d0'::uuid, 'سلك نحاس معزول المدينة 16 مم', 'أسلاك نحاس معزول CU/PVC 450/750V', 10860::numeric, '2026-12-03T16:00:10.739136+00:00'::timestamptz, 'roll'),
    ('317209dc-3baa-4f83-800e-67b82a2e598a'::uuid, 'كابل نحاس مسلح 3x185+95', 'كابلات نحاس ضغط منخفض CU/XLPE/PVC 0.6/1KV', 7128::numeric, '2026-12-03T16:00:10.739136+00:00'::timestamptz, 'meter'),
    ('3202a899-30ab-43da-9983-58b4e7d22f16'::uuid, 'سلك نحاس معزول الأقصى 3 مم', 'أسلاك نحاس معزول CU/PVC 450/750V', 2634::numeric, '2026-12-03T16:00:10.739136+00:00'::timestamptz, 'roll'),
    ('3334ffae-9d5a-43dd-a154-910f97b4a9d1'::uuid, 'كابل ألومنيوم 16 مم - خفيف', 'كابلات ألومنيوم AL/PVC 0.6/1KV', 690::numeric, '2026-12-03T14:16:15.496+00:00'::timestamptz, 'roll'),
    ('35cc8898-fb3b-4e23-9ddb-484d14252c48'::uuid, 'سلك نحاس معزول المدينة 3 مم', 'أسلاك نحاس معزول CU/PVC 450/750V', 2316::numeric, '2026-12-03T16:00:10.739136+00:00'::timestamptz, 'roll'),
    ('362d410c-57f4-4587-9271-52b422de6f99'::uuid, 'كابل نحاس ترمو 3x150+70', 'كابلات نحاس ضغط منخفض CU/XLPE/PVC 0.6/1KV', 5148::numeric, '2026-12-03T16:00:10.739136+00:00'::timestamptz, 'meter'),
    ('38acba97-9dc4-47af-ad9a-00754783ba8b'::uuid, 'كابل ألومنيوم 25 مم - تقيل', 'كابلات ألومنيوم AL/PVC 0.6/1KV', 2309.99::numeric, '2026-12-03T14:16:15.496+00:00'::timestamptz, 'roll'),
    ('3b0b0417-f5fc-498e-9608-5d08885f60ce'::uuid, 'كابل نحاس مسلح 3x120+70', 'كابلات نحاس ضغط منخفض CU/XLPE/PVC 0.6/1KV', 4475::numeric, '2026-12-03T16:00:10.739136+00:00'::timestamptz, 'meter'),
    ('3ba6b2fc-2c5b-41b7-b730-98e8743227a7'::uuid, 'كابل نحاس ترمو شعر 2x7', 'كابلات نحاس ترمو شعر CU/PVC/PVC 0.6/1KV', 198::numeric, '2026-12-03T16:00:10.739136+00:00'::timestamptz, 'roll'),
    ('3c485f8f-2390-49ba-827c-ca25bf95b957'::uuid, 'كابل نحاس ترمو شعر 6x2 - المدينة وسط', 'كابلات نحاس ترمو شعر CU/PVC/PVC 0.6/1KV', 6936::numeric, '2026-12-03T16:00:10.739136+00:00'::timestamptz, 'roll'),
    ('3e07e8b7-2e5e-4e36-935b-5f77f119fbd9'::uuid, 'كابل نحاس ترمو شعر 1x2', 'كابلات نحاس ترمو شعر CU/PVC/PVC 0.6/1KV', 1944::numeric, '2026-12-03T16:00:10.739136+00:00'::timestamptz, 'roll'),
    ('3fe9a29b-c2a0-4009-8600-88389be9c875'::uuid, 'سلك نحاس معزول جراند جدة 6 مم', 'أسلاك نحاس معزول CU/PVC 450/750V', 3353::numeric, '2026-12-03T16:00:10.739136+00:00'::timestamptz, 'roll'),
    ('4122127b-55c5-4d8a-b7ff-ba42fef5bac4'::uuid, 'كابل نحاس ترمو شعر 3x2 - المدينة وسط', 'كابلات نحاس ترمو شعر CU/PVC/PVC 0.6/1KV', 3655.5::numeric, '2026-12-03T16:00:10.739136+00:00'::timestamptz, 'roll'),
    ('41e170e4-9810-49e8-a9dc-6e49e43747a3'::uuid, 'كابل ألومنيوم 50 مم - تقيل', 'كابلات ألومنيوم AL/PVC 0.6/1KV', 3922.99::numeric, '2026-12-03T14:16:15.496+00:00'::timestamptz, 'roll'),
    ('42909245-22ef-4e54-9770-665cc16c37d9'::uuid, 'كابل نحاس ترمو شعر 3x4', 'كابلات نحاس ترمو شعر CU/PVC/PVC 0.6/1KV', 13326::numeric, '2026-12-03T16:00:10.739136+00:00'::timestamptz, 'roll'),
    ('4314092a-81b9-4f77-b016-7be3c67a64b2'::uuid, 'كابل ألومنيوم 70 مم - تقيل', 'كابلات ألومنيوم AL/PVC 0.6/1KV', 6239.98::numeric, '2026-12-03T14:16:15.496+00:00'::timestamptz, 'roll'),
    ('432c73d0-b50b-4748-a97d-3152d118fa7e'::uuid, 'كابل نحاس ترمو شعر 4x5', 'كابلات نحاس ترمو شعر CU/PVC/PVC 0.6/1KV', 238::numeric, '2026-12-03T16:00:10.739136+00:00'::timestamptz, 'roll'),
    ('4365ba7b-3b62-4ff8-8901-8ba11207ca63'::uuid, 'كابل نحاس ترمو شعر 4x2 - المدينة وسط', 'كابلات نحاس ترمو شعر CU/PVC/PVC 0.6/1KV', 4708.5::numeric, '2026-12-03T16:00:10.739136+00:00'::timestamptz, 'roll'),
    ('43e6ff8d-6b96-4abd-b428-fd78169b8800'::uuid, 'سلك نحاس معزول الأقصى 2 مم', 'أسلاك نحاس معزول CU/PVC 450/750V', 1875::numeric, '2026-12-03T16:00:10.739136+00:00'::timestamptz, 'roll'),
    ('4466650f-16d4-4e5f-aac4-0e780d0ff505'::uuid, 'كابل نحاس ترمو شعر 16x5', 'كابلات نحاس ترمو شعر CU/PVC/PVC 0.6/1KV', 792::numeric, '2026-12-03T16:00:10.739136+00:00'::timestamptz, 'roll'),
    ('475461ec-3346-4de4-b0f8-c930cefc8093'::uuid, 'كابل نحاس ترمو شعر 3x3', 'كابلات نحاس ترمو شعر CU/PVC/PVC 0.6/1KV', 10356::numeric, '2026-12-03T16:00:10.739136+00:00'::timestamptz, 'roll'),
    ('48d597d9-2597-44e1-9920-fe8a18dd031c'::uuid, 'كابل ألومنيوم 70 مم - وسط', 'كابلات ألومنيوم AL/PVC 0.6/1KV', 5039.98::numeric, '2026-12-03T14:16:15.496+00:00'::timestamptz, 'roll'),
    ('495ebf8f-b7e4-42b3-8e3d-aec999aa43f9'::uuid, 'سلك نحاس معزول الأقصى 25 مم', 'أسلاك نحاس معزول CU/PVC 450/750V', 22422::numeric, '2026-12-03T16:00:10.739136+00:00'::timestamptz, 'roll'),
    ('4ab5e0f8-5301-40c6-98d6-8cea9a57701a'::uuid, 'كابل نحاس ترمو شعر 50x4', 'كابلات نحاس ترمو شعر CU/PVC/PVC 0.6/1KV', 2020::numeric, '2026-12-03T16:00:10.739136+00:00'::timestamptz, 'meter'),
    ('4e8b14b0-15d8-4178-9b2a-5af3c6054561'::uuid, 'سلك نحاس معزول MG 3 مم', 'أسلاك نحاس معزول CU/PVC 450/750V', 2084::numeric, '2026-12-03T16:00:10.739136+00:00'::timestamptz, 'roll'),
    ('511a8b2a-c050-410c-b7d5-1ac90b8771aa'::uuid, 'كابل نحاس ترمو شعر 6x4', 'كابلات نحاس ترمو شعر CU/PVC/PVC 0.6/1KV', 24948::numeric, '2026-12-03T16:00:10.739136+00:00'::timestamptz, 'roll'),
    ('5379f3f3-8365-4c71-a63c-e5db51414e42'::uuid, 'سلك نحاس معزول MG 1 مم', 'أسلاك نحاس معزول CU/PVC 450/750V', 740::numeric, '2026-12-03T16:00:10.739136+00:00'::timestamptz, 'roll'),
    ('54a6936d-f77f-4536-817d-1aebcd9134bb'::uuid, 'كابل ألومنيوم 120 مم - خفيف', 'كابلات ألومنيوم AL/PVC 0.6/1KV', 0::numeric, '2026-12-03T14:16:15.496+00:00'::timestamptz, 'roll'),
    ('55795953-92d0-43d8-8c9c-05e896479953'::uuid, 'كابل نحاس ترمو 3x95+50', 'كابلات نحاس ضغط منخفض CU/XLPE/PVC 0.6/1KV', 3366::numeric, '2026-12-03T16:00:10.739136+00:00'::timestamptz, 'meter'),
    ('569d9ec8-4c14-4ae6-b250-9e73649f6d82'::uuid, 'سلك نحاس معزول الأقصى 6 مم', 'أسلاك نحاس معزول CU/PVC 450/750V', 5130::numeric, '2026-12-03T16:00:10.739136+00:00'::timestamptz, 'roll'),
    ('595740d7-21ad-4c7e-8c78-d2f0ab84ed04'::uuid, 'كابل نحاس مسلح 3x50+25', 'كابلات نحاس ضغط منخفض CU/XLPE/PVC 0.6/1KV', 1940::numeric, '2026-12-03T16:00:10.739136+00:00'::timestamptz, 'meter'),
    ('59e33f1a-0f00-410a-b50b-5c02b221fab6'::uuid, 'كابل ألومنيوم 35 مم - وسط', 'كابلات ألومنيوم AL/PVC 0.6/1KV', 2377.99::numeric, '2026-12-03T14:16:15.496+00:00'::timestamptz, 'roll'),
    ('5adb90d7-6a4d-4219-8eea-d389c1b52a1b'::uuid, 'كابل نحاس ترمو شعر 16x4', 'كابلات نحاس ترمو شعر CU/PVC/PVC 0.6/1KV', 614::numeric, '2026-12-03T16:00:10.739136+00:00'::timestamptz, 'meter'),
    ('5ba8bb76-16ec-4467-af1d-45703abc911b'::uuid, 'سلك نحاس معزول الأقصى 50 مم', 'أسلاك نحاس معزول CU/PVC 450/750V', 460::numeric, '2026-12-03T16:00:10.739136+00:00'::timestamptz, 'roll'),
    ('6324c985-fcdb-4006-af8e-86364aca4bc7'::uuid, 'سلك نحاس معزول جراند جدة 1 مم', 'أسلاك نحاس معزول CU/PVC 450/750V', 0::numeric, '2026-12-03T16:00:10.739136+00:00'::timestamptz, 'roll'),
    ('6709f646-7d79-449c-a2bd-71277530de28'::uuid, 'سلك نحاس معزول الأقصى 4 مم', 'أسلاك نحاس معزول CU/PVC 450/750V', 3405::numeric, '2026-12-03T16:00:10.739136+00:00'::timestamptz, 'roll'),
    ('6a8ed914-35a7-4675-98d9-bee7d45f2553'::uuid, 'كابل نحاس ترمو 3x185+95', 'كابلات نحاس ضغط منخفض CU/XLPE/PVC 0.6/1KV', 6902::numeric, '2026-12-03T16:00:10.739136+00:00'::timestamptz, 'meter'),
    ('6b50a620-47b8-4787-b9a2-e103db8e688e'::uuid, 'سلك نحاس معزول الأقصى 150 مم', 'أسلاك نحاس معزول CU/PVC 450/750V', 1307::numeric, '2026-12-03T16:00:10.739136+00:00'::timestamptz, 'roll'),
    ('6ca42b7d-0d5e-4d13-afbd-bb554feae2f1'::uuid, 'كابل نحاس مسلح 3x300+150', 'كابلات نحاس ضغط منخفض CU/XLPE/PVC 0.6/1KV', 11484::numeric, '2026-12-03T16:00:10.739136+00:00'::timestamptz, 'meter'),
    ('6db6c1bc-29c9-408d-b233-bb85626a4bdb'::uuid, 'كابل نحاس ترمو شعر 4x2', 'كابلات نحاس ترمو شعر CU/PVC/PVC 0.6/1KV', 9504::numeric, '2026-12-03T16:00:10.739136+00:00'::timestamptz, 'roll'),
    ('6ec7e5e1-c162-4a59-969e-173b9e842e6d'::uuid, 'سلك نحاس معزول الأقصى 35 مم', 'أسلاك نحاس معزول CU/PVC 450/750V', 29502::numeric, '2026-12-03T16:00:10.739136+00:00'::timestamptz, 'roll'),
    ('6f724997-8d83-486b-9a54-d41c7b2bebb6'::uuid, 'كابل نحاس ترمو شعر 2x3', 'كابلات نحاس ترمو شعر CU/PVC/PVC 0.6/1KV', 5202::numeric, '2026-12-03T16:00:10.739136+00:00'::timestamptz, 'roll'),
    ('728d9b1d-b2a4-4eba-8955-c2014dd92db1'::uuid, 'كابل نحاس ترمو شعر 2x2 - المدينة وسط', 'كابلات نحاس ترمو شعر CU/PVC/PVC 0.6/1KV', 2461.5::numeric, '2026-12-03T16:00:10.739136+00:00'::timestamptz, 'roll'),
    ('72c1b022-ead2-47cc-a6a4-b7be25394a18'::uuid, 'كابل ألومنيوم 70 مم - خفيف', 'كابلات ألومنيوم AL/PVC 0.6/1KV', 4199.98::numeric, '2026-12-03T14:16:15.496+00:00'::timestamptz, 'roll'),
    ('73db9f1e-856f-4bb3-afa0-86bf98ce01d3'::uuid, 'سلك نحاس معزول جراند جدة 3 مم', 'أسلاك نحاس معزول CU/PVC 450/750V', 1818::numeric, '2026-12-03T16:00:10.739136+00:00'::timestamptz, 'roll'),
    ('74213e52-7dbc-4b71-9353-dae011e074e5'::uuid, 'سلك نحاس معزول MG 16 مم', 'أسلاك نحاس معزول CU/PVC 450/750V', 9774::numeric, '2026-12-03T16:00:10.739136+00:00'::timestamptz, 'roll'),
    ('742d18ac-1310-4aed-8873-77a5c3131dd8'::uuid, 'كابل نحاس مسلح 4x16', 'كابلات نحاس ضغط منخفض CU/XLPE/PVC 0.6/1KV', 673::numeric, '2026-12-03T16:00:10.739136+00:00'::timestamptz, 'meter'),
    ('747a93bf-1566-47d9-a926-30e082d024cb'::uuid, 'كابل ألومنيوم 95 مم - تقيل', 'كابلات ألومنيوم AL/PVC 0.6/1KV', 0::numeric, '2026-12-03T14:16:15.496+00:00'::timestamptz, 'roll'),
    ('75186708-5622-41f6-ab3c-03306f77f04d'::uuid, 'كابل نحاس ترمو شعر 16x2', 'كابلات نحاس ترمو شعر CU/PVC/PVC 0.6/1KV', 329::numeric, '2026-12-03T16:00:10.739136+00:00'::timestamptz, 'meter'),
    ('75a1102f-4485-4bfc-9baa-129eec8b1b21'::uuid, 'كابل ألومنيوم 120 مم - وسط', 'كابلات ألومنيوم AL/PVC 0.6/1KV', 0::numeric, '2026-12-03T14:16:15.496+00:00'::timestamptz, 'roll'),
    ('7b7a6658-55b7-407c-a911-51549839362a'::uuid, 'كابل نحاس مسلح 3x35+16', 'كابلات نحاس ضغط منخفض CU/XLPE/PVC 0.6/1KV', 1426::numeric, '2026-12-03T16:00:10.739136+00:00'::timestamptz, 'meter'),
    ('7c240cd7-ace7-42a6-9d2f-2bd3651bf703'::uuid, 'سلك نحاس معزول الأقصى 1 مم', 'أسلاك نحاس معزول CU/PVC 450/750V', 1131::numeric, '2026-12-03T16:00:10.739136+00:00'::timestamptz, 'roll'),
    ('7d2eb5f4-4e77-42ab-a890-aa697f98a2d4'::uuid, 'سلك نحاس معزول المدينة 2 مم', 'أسلاك نحاس معزول CU/PVC 450/750V', 1755::numeric, '2026-12-03T16:00:10.739136+00:00'::timestamptz, 'roll'),
    ('7fcd9c35-e36c-438e-bad2-995b997c5fdd'::uuid, 'سلك نحاس مجدول شعر 2x2', 'سلك نحاس مجدول CU/PVC', 0::numeric, '2026-12-03T16:00:10.739136+00:00'::timestamptz, 'roll'),
    ('807ee4a9-4094-40e0-a2ef-d5896709324c'::uuid, 'كابل نحاس ترمو 3x70+35', 'كابلات نحاس ضغط منخفض CU/XLPE/PVC 0.6/1KV', 2594::numeric, '2026-12-03T16:00:10.739136+00:00'::timestamptz, 'meter'),
    ('8370f962-aa1e-42cc-ac77-be82c91ff997'::uuid, 'كابل نحاس ترمو 4x25', 'كابلات نحاس ضغط منخفض CU/XLPE/PVC 0.6/1KV', 1069::numeric, '2026-12-03T16:00:10.739136+00:00'::timestamptz, 'meter'),
    ('842287f5-8f4a-431b-a8b7-ec9e121849fa'::uuid, 'سلك نحاس معزول المدينة 1.5 مم', 'أسلاك نحاس معزول CU/PVC 450/750V', 1253::numeric, '2026-12-03T16:00:10.739136+00:00'::timestamptz, 'roll'),
    ('845bb0a1-7ac2-49bf-97f1-06350d08ef91'::uuid, 'كابل ألومنيوم 16 مم - تقيل', 'كابلات ألومنيوم AL/PVC 0.6/1KV', 1583::numeric, '2026-12-03T14:16:15.496+00:00'::timestamptz, 'roll'),
    ('85c2ce0c-6807-4a1c-b733-0c1df6bf9abe'::uuid, 'كابل نحاس ترمو شعر 2x2', 'كابلات نحاس ترمو شعر CU/PVC/PVC 0.6/1KV', 3519::numeric, '2026-12-03T16:00:10.739136+00:00'::timestamptz, 'roll'),
    ('889e4ef2-84a0-4926-a3d0-136ce839cb3f'::uuid, 'كابل نحاس ترمو شعر 2x2 - خفيف', 'كابلات نحاس ترمو شعر CU/PVC/PVC 0.6/1KV', 1752::numeric, '2026-12-03T16:00:10.739136+00:00'::timestamptz, 'roll'),
    ('88ce4b04-c9c5-46ba-8f2a-b4a1b6e3bbc9'::uuid, 'سلك نحاس معزول جراند جدة 1.5 مم', 'أسلاك نحاس معزول CU/PVC 450/750V', 896::numeric, '2026-12-03T16:00:10.739136+00:00'::timestamptz, 'roll'),
    ('8b8e035e-e3f1-47a2-89b6-2122701c0c50'::uuid, 'سلك نحاس معزول المدينة 4 مم', 'أسلاك نحاس معزول CU/PVC 450/750V', 3035::numeric, '2026-12-03T16:00:10.739136+00:00'::timestamptz, 'roll'),
    ('8ddf62af-ad38-4905-b601-184fd4801974'::uuid, 'كابل نحاس ترمو شعر 25x4', 'كابلات نحاس ترمو شعر CU/PVC/PVC 0.6/1KV', 1090::numeric, '2026-12-03T16:00:10.739136+00:00'::timestamptz, 'meter'),
    ('8e96c86f-9783-46c0-9af7-f389436070c9'::uuid, 'كابل ألومنيوم 25 مم - خفيف', 'كابلات ألومنيوم AL/PVC 0.6/1KV', 0::numeric, '2026-12-03T14:16:15.496+00:00'::timestamptz, 'roll'),
    ('8fc30244-296f-43a6-8d2f-c4d358c6a6da'::uuid, 'كابل نحاس ترمو شعر 120x4', 'كابلات نحاس ترمو شعر CU/PVC/PVC 0.6/1KV', 4831::numeric, '2026-12-03T16:00:10.739136+00:00'::timestamptz, 'meter'),
    ('91b5e215-b268-4abf-89af-1b36d441dd92'::uuid, 'كابل نحاس ترمو شعر 1x2 - خفيف', 'كابلات نحاس ترمو شعر CU/PVC/PVC 0.6/1KV', 1020.75::numeric, '2026-12-03T16:00:10.739136+00:00'::timestamptz, 'roll'),
    ('92fd9cf2-3721-44a7-94f0-d9759bfff216'::uuid, 'سلك نحاس معزول المدينة 1 مم', 'أسلاك نحاس معزول CU/PVC 450/750V', 822::numeric, '2026-12-03T16:00:10.739136+00:00'::timestamptz, 'roll'),
    ('94098c9f-8b8d-4548-b812-26786af60ed5'::uuid, 'كابل ألومنيوم 35 مم - خفيف', 'كابلات ألومنيوم AL/PVC 0.6/1KV', 1658::numeric, '2026-12-03T14:16:15.496+00:00'::timestamptz, 'roll'),
    ('98b31526-4fee-4209-84aa-21da975e76a2'::uuid, 'كابل نحاس ترمو شعر 6x5', 'كابلات نحاس ترمو شعر CU/PVC/PVC 0.6/1KV', 337::numeric, '2026-12-03T16:00:10.739136+00:00'::timestamptz, 'roll'),
    ('9a428bfc-347d-4b18-8540-889a472e987e'::uuid, 'كابل نحاس ترمو شعر 3x2 - خفيف', 'كابلات نحاس ترمو شعر CU/PVC/PVC 0.6/1KV', 2685::numeric, '2026-12-03T16:00:10.739136+00:00'::timestamptz, 'roll'),
    ('9b05bc86-23d1-4dea-a7dd-82db9b0143c0'::uuid, 'سلك نحاس معزول MG 10 مم', 'أسلاك نحاس معزول CU/PVC 450/750V', 6453::numeric, '2026-12-03T16:00:10.739136+00:00'::timestamptz, 'roll'),
    ('9b110816-6bd6-434c-beec-aebcd7be5d80'::uuid, 'كابل نحاس مسلح 3x70+35', 'كابلات نحاس ضغط منخفض CU/XLPE/PVC 0.6/1KV', 2732::numeric, '2026-12-03T16:00:10.739136+00:00'::timestamptz, 'meter'),
    ('9d94f5e3-0593-4940-b1ea-91633fae12b7'::uuid, 'سلك نحاس معزول الأقصى 240 مم', 'أسلاك نحاس معزول CU/PVC 450/750V', 21319::numeric, '2026-12-03T16:00:10.739136+00:00'::timestamptz, 'roll'),
    ('9deba510-5068-455d-bd0d-6e23ff519a80'::uuid, 'كابل نحاس ترمو شعر 240x4', 'كابلات نحاس ترمو شعر CU/PVC/PVC 0.6/1KV', 9504::numeric, '2026-12-03T16:00:10.739136+00:00'::timestamptz, 'meter'),
    ('a15e110f-cf11-46be-99f6-1af2c5ae503b'::uuid, 'سلك نحاس معزول الأقصى 16 مم', 'أسلاك نحاس معزول CU/PVC 450/750V', 13206::numeric, '2026-12-03T16:00:10.739136+00:00'::timestamptz, 'roll'),
    ('a22d8cb8-1d22-484c-a353-cef60716067e'::uuid, 'كابل نحاس ترمو شعر 4x2 - خفيف', 'كابلات نحاس ترمو شعر CU/PVC/PVC 0.6/1KV', 3459::numeric, '2026-12-03T16:00:10.739136+00:00'::timestamptz, 'roll'),
    ('a472b647-1f1d-4d21-adb1-00b7f45fe08d'::uuid, 'كابل نحاس ترمو 3x300+150', 'كابلات نحاس ضغط منخفض CU/XLPE/PVC 0.6/1KV', 11155::numeric, '2026-12-03T16:00:10.739136+00:00'::timestamptz, 'meter'),
    ('a6858f34-f3e6-44ee-9d26-be3fe3f4475d'::uuid, 'سلك نحاس معزول الأقصى 95 مم', 'أسلاك نحاس معزول CU/PVC 450/750V', 863::numeric, '2026-12-03T16:00:10.739136+00:00'::timestamptz, 'roll'),
    ('a8c72491-0024-4da9-b5c3-e16d8f42d06c'::uuid, 'سلك نحاس معزول الأقصى 10 مم', 'أسلاك نحاس معزول CU/PVC 450/750V', 8379::numeric, '2026-12-03T16:00:10.739136+00:00'::timestamptz, 'roll'),
    ('aa8e62b6-452f-4771-8405-701232748749'::uuid, 'كابل نحاس ترمو شعر 150x4', 'كابلات نحاس ترمو شعر CU/PVC/PVC 0.6/1KV', 5702::numeric, '2026-12-03T16:00:10.739136+00:00'::timestamptz, 'meter'),
    ('ad0beb1e-a0b4-44c7-a137-c3f7b8a7af03'::uuid, 'كابل ألومنيوم 50 مم - وسط', 'كابلات ألومنيوم AL/PVC 0.6/1KV', 0::numeric, '2026-12-03T14:16:15.496+00:00'::timestamptz, 'roll'),
    ('ad45d54a-0b0c-4fdf-b028-812855be70cc'::uuid, 'سلك نحاس معزول جراند جدة 16 مم', 'أسلاك نحاس معزول CU/PVC 450/750V', 9774::numeric, '2026-12-03T16:00:10.739136+00:00'::timestamptz, 'roll'),
    ('b1afeae7-43a8-4943-97bc-a162d42b2e7e'::uuid, 'كابل نحاس ترمو شعر 300x4', 'كابلات نحاس ترمو شعر CU/PVC/PVC 0.6/1KV', 11880::numeric, '2026-12-03T16:00:10.739136+00:00'::timestamptz, 'meter'),
    ('b4cec638-9c3a-4744-80c2-c3b4cf7990ca'::uuid, 'كابل نحاس مسلح 3x150+70', 'كابلات نحاس ضغط منخفض CU/XLPE/PVC 0.6/1KV', 5346::numeric, '2026-12-03T16:00:10.739136+00:00'::timestamptz, 'meter'),
    ('b765b8c6-1e15-4390-8951-0c3536616fdf'::uuid, 'سلك نحاس معزول جراند جدة 4 مم', 'أسلاك نحاس معزول CU/PVC 450/750V', 2389::numeric, '2026-12-03T16:00:10.739136+00:00'::timestamptz, 'roll'),
    ('b9cb3b2c-ef99-46a7-9d4a-cd3422a63324'::uuid, 'كابل ألومنيوم 95 مم - خفيف', 'كابلات ألومنيوم AL/PVC 0.6/1KV', 0::numeric, '2026-12-03T14:16:15.496+00:00'::timestamptz, 'roll'),
    ('bbfc904f-bd68-4e88-b3d6-da2b1ff4559d'::uuid, 'كابل نحاس ترمو 4x35', 'كابلات نحاس ضغط منخفض CU/XLPE/PVC 0.6/1KV', 1434::numeric, '2026-12-03T16:00:10.739136+00:00'::timestamptz, 'meter'),
    ('c298fd38-f65d-49f5-ac83-5d2a6b71b217'::uuid, 'كابل ألومنيوم 95 مم - وسط', 'كابلات ألومنيوم AL/PVC 0.6/1KV', 0::numeric, '2026-12-03T14:16:15.496+00:00'::timestamptz, 'roll'),
    ('c301d413-a449-4932-8ea4-3e7aff986eab'::uuid, 'كابل نحاس ترمو شعر 10x3', 'كابلات نحاس ترمو شعر CU/PVC/PVC 0.6/1KV', 317::numeric, '2026-12-03T16:00:10.739136+00:00'::timestamptz, 'roll'),
    ('c423244c-4a85-42f5-bdd9-cef0ec54196d'::uuid, 'كابل نحاس مسلح 4x35', 'كابلات نحاس ضغط منخفض CU/XLPE/PVC 0.6/1KV', 1525::numeric, '2026-12-03T16:00:10.739136+00:00'::timestamptz, 'meter'),
    ('c42bc104-8822-48b2-bc49-fcd853a659e0'::uuid, 'كابل نحاس ترمو 4x10', 'كابلات نحاس ضغط منخفض CU/XLPE/PVC 0.6/1KV', 416::numeric, '2026-12-03T16:00:10.739136+00:00'::timestamptz, 'meter'),
    ('c5a66892-c1ad-440d-82b7-60cd53a211e5'::uuid, 'سلك نحاس معزول المدينة 10 مم', 'أسلاك نحاس معزول CU/PVC 450/750V', 7170::numeric, '2026-12-03T16:00:10.739136+00:00'::timestamptz, 'roll'),
    ('c799e7f5-686e-414b-a882-3c2fb464e98b'::uuid, 'كابل نحاس ترمو 3x120+70', 'كابلات نحاس ضغط منخفض CU/XLPE/PVC 0.6/1KV', 4277::numeric, '2026-12-03T16:00:10.739136+00:00'::timestamptz, 'meter'),
    ('ce426dcd-b016-4ee6-90c7-d06a6b35c4b8'::uuid, 'كابل نحاس ترمو شعر 3x2', 'كابلات نحاس ترمو شعر CU/PVC/PVC 0.6/1KV', 7207::numeric, '2026-12-03T16:00:10.739136+00:00'::timestamptz, 'roll'),
    ('d13e6afe-0356-421e-8719-c829f6f5d399'::uuid, 'كابل نحاس ترمو 3x50+25', 'كابلات نحاس ضغط منخفض CU/XLPE/PVC 0.6/1KV', 1806::numeric, '2026-12-03T16:00:10.739136+00:00'::timestamptz, 'meter'),
    ('d2987996-14ba-4caa-93c0-f76ba8d828c1'::uuid, 'سلك نحاس مجدول شعر 1x2', 'سلك نحاس مجدول CU/PVC', 772.5::numeric, '2026-12-03T16:00:10.739136+00:00'::timestamptz, 'roll'),
    ('d36711cd-0735-4386-b032-5f97355dcc55'::uuid, 'كابل ألومنيوم 25 مم - وسط', 'كابلات ألومنيوم AL/PVC 0.6/1KV', 1604.99::numeric, '2026-12-03T14:16:15.496+00:00'::timestamptz, 'roll'),
    ('d8dc3852-6ff3-4d66-b6f8-c61cb17ab2f5'::uuid, 'كابل نحاس ترمو 4x16', 'كابلات نحاس ضغط منخفض CU/XLPE/PVC 0.6/1KV', 614::numeric, '2026-12-03T16:00:10.739136+00:00'::timestamptz, 'meter'),
    ('d9b9025e-72bf-4b13-93c6-ca93d8734001'::uuid, 'كابل نحاس ترمو شعر 6x2 - خفيف', 'كابلات نحاس ترمو شعر CU/PVC/PVC 0.6/1KV', 4740::numeric, '2026-12-03T16:00:10.739136+00:00'::timestamptz, 'roll'),
    ('dbe91d51-fc28-4714-bb79-4d2f1d82250a'::uuid, 'كابل نحاس ترمو شعر 1.5x2', 'كابلات نحاس ترمو شعر CU/PVC/PVC 0.6/1KV', 4258::numeric, '2026-12-03T16:00:10.739136+00:00'::timestamptz, 'roll'),
    ('dcb9d5f9-b954-47c4-a09a-0a04f42d0c21'::uuid, 'كابل نحاس ترمو شعر 16x3', 'كابلات نحاس ترمو شعر CU/PVC/PVC 0.6/1KV', 456::numeric, '2026-12-03T16:00:10.739136+00:00'::timestamptz, 'meter'),
    ('dd5adc3e-5417-485a-be95-e61e96676c4e'::uuid, 'كابل نحاس ترمو 3x35+16', 'كابلات نحاس ضغط منخفض CU/XLPE/PVC 0.6/1KV', 1327::numeric, '2026-12-03T16:00:10.739136+00:00'::timestamptz, 'meter'),
    ('de9d5d8e-2105-41a1-8d05-d39d22187465'::uuid, 'سلك نحاس معزول الأقصى 120 مم', 'أسلاك نحاس معزول CU/PVC 450/750V', 1038::numeric, '2026-12-03T16:00:10.739136+00:00'::timestamptz, 'roll'),
    ('defe5e42-d7e3-4221-97ef-3db0fd6efc57'::uuid, 'كابل نحاس مسلح 3x240+120', 'كابلات نحاس ضغط منخفض CU/XLPE/PVC 0.6/1KV', 9148::numeric, '2026-12-03T16:00:10.739136+00:00'::timestamptz, 'meter'),
    ('e00aaf9d-735e-4666-9638-d82b6d80e8ea'::uuid, 'سلك نحاس معزول جراند جدة 2 مم', 'أسلاك نحاس معزول CU/PVC 450/750V', 1317::numeric, '2026-12-03T16:00:10.739136+00:00'::timestamptz, 'roll'),
    ('e16a3583-498f-4143-a99f-3c149b401521'::uuid, 'كابل نحاس ترمو شعر 35x4', 'كابلات نحاس ترمو شعر CU/PVC/PVC 0.6/1KV', 1505::numeric, '2026-12-03T16:00:10.739136+00:00'::timestamptz, 'meter'),
    ('e174509b-dcb9-4af9-a4a4-c14acc64ffd9'::uuid, 'سلك نحاس معزول جراند جدة 10 مم', 'أسلاك نحاس معزول CU/PVC 450/750V', 6453::numeric, '2026-12-03T16:00:10.739136+00:00'::timestamptz, 'roll'),
    ('e1b5d36f-3b9d-4231-a845-656ca5a9e5ca'::uuid, 'كابل نحاس ترمو شعر 185x4', 'كابلات نحاس ترمو شعر CU/PVC/PVC 0.6/1KV', 7366::numeric, '2026-12-03T16:00:10.739136+00:00'::timestamptz, 'meter'),
    ('e57c2f6d-69e9-41b9-a289-3384d5038333'::uuid, 'كابل نحاس ترمو شعر 10x4', 'كابلات نحاس ترمو شعر CU/PVC/PVC 0.6/1KV', 436::numeric, '2026-12-03T16:00:10.739136+00:00'::timestamptz, 'roll'),
    ('e680bed4-c9ef-4f65-a000-1fd97ce91f87'::uuid, 'كابل نحاس ترمو شعر 95x4', 'كابلات نحاس ترمو شعر CU/PVC/PVC 0.6/1KV', 3960::numeric, '2026-12-03T16:00:10.739136+00:00'::timestamptz, 'meter'),
    ('e6a535f4-313b-409f-82a5-f9eab906f712'::uuid, 'سلك نحاس معزول الأقصى 70 مم', 'أسلاك نحاس معزول CU/PVC 450/750V', 614::numeric, '2026-12-03T16:00:10.739136+00:00'::timestamptz, 'roll'),
    ('e8e03655-b675-4185-ba43-cafc88a29692'::uuid, 'كابل نحاس ترمو شعر 10x2', 'كابلات نحاس ترمو شعر CU/PVC/PVC 0.6/1KV', 227::numeric, '2026-12-03T16:00:10.739136+00:00'::timestamptz, 'roll'),
    ('e965cb59-e885-4230-abc4-78fb6251810b'::uuid, 'سلك نحاس معزول MG 4 مم', 'أسلاك نحاس معزول CU/PVC 450/750V', 2731::numeric, '2026-12-03T16:00:10.739136+00:00'::timestamptz, 'roll'),
    ('eab7dfeb-87bc-49bc-a96d-652f00fbc979'::uuid, 'كابل ألومنيوم 16 مم - وسط', 'كابلات ألومنيوم AL/PVC 0.6/1KV', 1289.99::numeric, '2026-12-03T14:16:15.496+00:00'::timestamptz, 'roll'),
    ('eca070e2-5fd1-4283-8bbd-2a8575732277'::uuid, 'كابل نحاس ترمو شعر 1x2 - المدينة وسط', 'كابلات نحاس ترمو شعر CU/PVC/PVC 0.6/1KV', 1390.5::numeric, '2026-12-03T16:00:10.739136+00:00'::timestamptz, 'roll'),
    ('ee993447-5b7a-4110-9c74-5e30fac0e885'::uuid, 'كابل نحاس ترمو شعر 1x4', 'كابلات نحاس ترمو شعر CU/PVC/PVC 0.6/1KV', 5017::numeric, '2026-12-03T16:00:10.739136+00:00'::timestamptz, 'roll'),
    ('f4c379e8-affa-449a-8a9e-07142390a098'::uuid, 'سلك نحاس معزول MG 2 مم', 'أسلاك نحاس معزول CU/PVC 450/750V', 1580::numeric, '2026-12-03T16:00:10.739136+00:00'::timestamptz, 'roll'),
    ('f5d24b5c-a5fb-4a2f-9c7d-6b011632f039'::uuid, 'كابل نحاس ترمو شعر 10x5', 'كابلات نحاس ترمو شعر CU/PVC/PVC 0.6/1KV', 594::numeric, '2026-12-03T16:00:10.739136+00:00'::timestamptz, 'roll'),
    ('fb8ec1f5-3dd8-4afc-9a89-665180b0ed12'::uuid, 'سلك نحاس معزول المدينة 6 مم', 'أسلاك نحاس معزول CU/PVC 450/750V', 4611::numeric, '2026-12-03T16:00:10.739136+00:00'::timestamptz, 'roll'),
    ('fd56e198-8aa6-4687-be10-f50634e90889'::uuid, 'كابل نحاس ترمو شعر 70x4', 'كابلات نحاس ترمو شعر CU/PVC/PVC 0.6/1KV', 2970::numeric, '2026-12-03T16:00:10.739136+00:00'::timestamptz, 'meter'),
    ('fdc89def-23c9-4230-87eb-970a1f492e93'::uuid, 'كابل نحاس مسلح 3x95+50', 'كابلات نحاس ضغط منخفض CU/XLPE/PVC 0.6/1KV', 3505::numeric, '2026-12-03T16:00:10.739136+00:00'::timestamptz, 'meter')
  ),
  sale_unit_column AS (
    SELECT format_type(a.atttypid,a.atttypmod) AS column_type,
           a.attnotnull AS not_null,
           pg_get_expr(d.adbin,d.adrelid) AS default_expression
    FROM pg_attribute a
    LEFT JOIN pg_attrdef d ON d.adrelid=a.attrelid AND d.adnum=a.attnum
    WHERE a.attrelid=to_regclass('public.products') AND a.attname='sale_unit'
      AND a.attnum>0 AND NOT a.attisdropped
  ),
  baseline_differences AS (
    SELECT COALESCE(p.id,e.id) AS id,
           CASE WHEN p.id IS NULL THEN 'missing product id' WHEN e.id IS NULL THEN 'unexpected product id' ELSE 'baseline field mismatch' END AS issue,
           e.name AS expected_name,p.name AS actual_name,
           e.category AS expected_category,p.category AS actual_category,
           e.price AS expected_price,p.price AS actual_price,
           e.updated_at AS expected_updated_at,p.updated_at AS actual_updated_at
    FROM expected_products e
    FULL JOIN public.products p USING (id)
    WHERE p.id IS NULL OR e.id IS NULL
       OR p.name IS DISTINCT FROM e.name OR p.category IS DISTINCT FROM e.category
       OR p.price IS DISTINCT FROM e.price OR p.updated_at IS DISTINCT FROM e.updated_at
  ),
  baseline_summary AS (
    SELECT count(*) AS difference_count,
           COALESCE(jsonb_agg(jsonb_build_object('id',id,'issue',issue,
             'expected_name',expected_name,'actual_name',actual_name,
             'expected_category',expected_category,'actual_category',actual_category,
             'expected_price',expected_price,'actual_price',actual_price,
             'expected_updated_at',expected_updated_at,'actual_updated_at',actual_updated_at)
             ORDER BY id),'[]'::jsonb) AS differences
    FROM baseline_differences
  ),
  unit_differences AS (
    SELECT COALESCE(p.id,e.id) AS id,e.sale_unit AS expected_sale_unit,
           to_jsonb(p)->>'sale_unit' AS actual_sale_unit
    FROM expected_products e
    FULL JOIN public.products p USING (id)
    WHERE p.id IS NULL OR e.id IS NULL OR to_jsonb(p)->>'sale_unit' IS DISTINCT FROM e.sale_unit
  ),
  unit_summary AS (
    SELECT count(*) AS difference_count,
           COALESCE(jsonb_agg(jsonb_build_object('id',id,'expected_sale_unit',expected_sale_unit,
             'actual_sale_unit',actual_sale_unit) ORDER BY id),'[]'::jsonb) AS differences
    FROM unit_differences
  ),
  product_counts AS (
    SELECT count(*) AS total_count,
           count(*) FILTER (WHERE to_jsonb(p)->>'sale_unit'='meter') AS meter_count,
           count(*) FILTER (WHERE to_jsonb(p)->>'sale_unit'='roll') AS roll_count,
           count(*) FILTER (WHERE to_jsonb(p)->>'sale_unit' IS NULL
                             OR to_jsonb(p)->>'sale_unit' NOT IN ('meter','roll')) AS invalid_count
    FROM public.products p
  ),
  unit_constraint AS (
    SELECT count(*) FILTER (WHERE convalidated AND
      regexp_replace(pg_get_expr(conbin,conrelid),'[[:space:]()]','','g') IN
       ('sale_unit=ANYARRAY[''meter''::text,''roll''::text]',
        'sale_unit=ANYARRAY[''roll''::text,''meter''::text]')) AS exact_valid_constraint_count,
      COALESCE(jsonb_agg(jsonb_build_object('constraint',conname,'definition',pg_get_constraintdef(oid,true),
        'validated',convalidated) ORDER BY conname),'[]'::jsonb) AS constraints_found
    FROM pg_constraint
    WHERE conrelid=to_regclass('public.products') AND conname='products_sale_unit_check' AND contype='c'
  ),
  checks AS (
    SELECT 'sale_unit column exists' AS check_name,
           CASE WHEN EXISTS (SELECT 1 FROM sale_unit_column) THEN 'PASS' ELSE 'FAIL' END AS result,
           jsonb_build_object('column_count',(SELECT count(*) FROM sale_unit_column)) AS details
    UNION ALL
    SELECT 'sale_unit type is text',CASE WHEN EXISTS (SELECT 1 FROM sale_unit_column WHERE column_type='text') THEN 'PASS' ELSE 'FAIL' END,
           jsonb_build_object('actual_type',(SELECT max(column_type) FROM sale_unit_column))
    UNION ALL
    SELECT 'sale_unit DEFAULT is roll',CASE WHEN EXISTS (SELECT 1 FROM sale_unit_column
      WHERE regexp_replace(default_expression,'[[:space:]()]','','g')='''roll''::text') THEN 'PASS' ELSE 'FAIL' END,
           jsonb_build_object('default_expression',(SELECT max(default_expression) FROM sale_unit_column))
    UNION ALL
    SELECT 'sale_unit is NOT NULL',CASE WHEN EXISTS (SELECT 1 FROM sale_unit_column WHERE not_null) THEN 'PASS' ELSE 'FAIL' END,
           jsonb_build_object('attnotnull',(SELECT bool_or(not_null) FROM sale_unit_column))
    UNION ALL
    SELECT 'exact validated meter/roll CHECK exists',CASE WHEN (SELECT exact_valid_constraint_count FROM unit_constraint)=1 THEN 'PASS' ELSE 'FAIL' END,
           jsonb_build_object('exact_valid_constraints',(SELECT exact_valid_constraint_count FROM unit_constraint),
                              'constraints',(SELECT constraints_found FROM unit_constraint))
    UNION ALL
    SELECT 'product count is 139',CASE WHEN total_count=139 THEN 'PASS' ELSE 'FAIL' END,
           jsonb_build_object('actual',total_count,'expected',139) FROM product_counts
    UNION ALL
    SELECT 'meter count is 39',CASE WHEN meter_count=39 THEN 'PASS' ELSE 'FAIL' END,
           jsonb_build_object('actual',meter_count,'expected',39) FROM product_counts
    UNION ALL
    SELECT 'roll count is 100',CASE WHEN roll_count=100 THEN 'PASS' ELSE 'FAIL' END,
           jsonb_build_object('actual',roll_count,'expected',100) FROM product_counts
    UNION ALL
    SELECT 'no null or invalid units',CASE WHEN invalid_count=0 THEN 'PASS' ELSE 'FAIL' END,
           jsonb_build_object('actual',invalid_count,'expected',0) FROM product_counts
    UNION ALL
    SELECT 'IDs/names/categories/prices/updated_at match backup',
           CASE WHEN difference_count=0 THEN 'PASS' ELSE 'FAIL' END,
           jsonb_build_object('difference_count',difference_count,'differences',differences) FROM baseline_summary
    UNION ALL
    SELECT 'sale_unit values match ID mapping',
           CASE WHEN difference_count=0 THEN 'PASS' ELSE 'FAIL' END,
           jsonb_build_object('difference_count',difference_count,'differences',differences) FROM unit_summary
  )
  SELECT check_name,result,details FROM checks
) AS verification
ORDER BY check_name;
