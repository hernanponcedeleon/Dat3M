; ModuleID = '/opt/libvsync/test/queue/bounded_spsc.c'
source_filename = "/opt/libvsync/test/queue/bounded_spsc.c"
target datalayout = "e-m:e-p:32:32-Fi8-i64:64-v128:64:128-a:0:32-n32-S64"
target triple = "armv7-unknown-linux-gnueabihf"

%struct.bounded_spsc_t = type { ptr, %struct.vatomic32_s, %struct.vatomic32_s, i32 }
%struct.vatomic32_s = type { i32 }
%struct.point_s = type { i32, i32 }
%struct.run_info_t = type { i32, i32, i8, ptr }

@g_points = dso_local global [3 x ptr] zeroinitializer, align 4, !dbg !0
@g_queue = dso_local global %struct.bounded_spsc_t zeroinitializer, align 4, !dbg !92
@.str = private unnamed_addr constant [21 x i8] c"point->x == point->y\00", align 1, !dbg !53
@.str.1 = private unnamed_addr constant [40 x i8] c"/opt/libvsync/test/queue/bounded_spsc.c\00", align 1, !dbg !59
@__PRETTY_FUNCTION__.run = private unnamed_addr constant [18 x i8] c"void *run(void *)\00", align 1, !dbg !64
@.str.2 = private unnamed_addr constant [14 x i8] c"point->x == 1\00", align 1, !dbg !70
@.str.3 = private unnamed_addr constant [21 x i8] c"0 && \22dequeued NULL\22\00", align 1, !dbg !75
@g_buf = dso_local global [2 x ptr] zeroinitializer, align 4, !dbg !87
@.str.4 = private unnamed_addr constant [25 x i8] c"0 && \22allocation failed\22\00", align 1, !dbg !77
@__PRETTY_FUNCTION__.main = private unnamed_addr constant [15 x i8] c"int main(void)\00", align 1, !dbg !82
@g_cs_x = dso_local global %struct.vatomic32_s zeroinitializer, align 4, !dbg !108
@.str.5 = private unnamed_addr constant [10 x i8] c"q == NULL\00", align 1, !dbg !110
@.str.6 = private unnamed_addr constant [17 x i8] c"q && \22q == NULL\22\00", align 1, !dbg !115
@.str.7 = private unnamed_addr constant [49 x i8] c"/opt/libvsync/include/vsync/queue/bounded_spsc.h\00", align 1, !dbg !120
@__PRETTY_FUNCTION__.bounded_spsc_enq = private unnamed_addr constant [57 x i8] c"bounded_ret_t bounded_spsc_enq(bounded_spsc_t *, void *)\00", align 1, !dbg !125
@.str.8 = private unnamed_addr constant [10 x i8] c"v == NULL\00", align 1, !dbg !130
@.str.9 = private unnamed_addr constant [17 x i8] c"v && \22v == NULL\22\00", align 1, !dbg !132
@__PRETTY_FUNCTION__.bounded_spsc_deq = private unnamed_addr constant [58 x i8] c"bounded_ret_t bounded_spsc_deq(bounded_spsc_t *, void **)\00", align 1, !dbg !134
@.str.10 = private unnamed_addr constant [15 x i8] c"buffer is NULL\00", align 1, !dbg !139
@.str.11 = private unnamed_addr constant [22 x i8] c"b && \22buffer is NULL\22\00", align 1, !dbg !142
@__PRETTY_FUNCTION__.bounded_spsc_init = private unnamed_addr constant [61 x i8] c"void bounded_spsc_init(bounded_spsc_t *, void **, vuint32_t)\00", align 1, !dbg !147
@.str.12 = private unnamed_addr constant [19 x i8] c"buffer with 0 size\00", align 1, !dbg !152
@.str.13 = private unnamed_addr constant [31 x i8] c"s != 0 && \22buffer with 0 size\22\00", align 1, !dbg !157

; Function Attrs: noinline nounwind optnone
define dso_local ptr @run(ptr noundef %0) #0 !dbg !173 {
  %2 = alloca ptr, align 4
  %3 = alloca i32, align 4
  %4 = alloca i32, align 4
  %5 = alloca ptr, align 4
  %6 = alloca i32, align 4
  %7 = alloca ptr, align 4
  %8 = alloca ptr, align 4
  store ptr %0, ptr %2, align 4
    #dbg_declare(ptr %2, !175, !DIExpression(), !176)
    #dbg_declare(ptr %3, !177, !DIExpression(), !178)
  %9 = load ptr, ptr %2, align 4, !dbg !179
  %10 = ptrtoint ptr %9 to i32, !dbg !180
  store i32 %10, ptr %3, align 4, !dbg !178
  %11 = load i32, ptr %3, align 4, !dbg !181
  %12 = icmp eq i32 %11, 0, !dbg !183
  br i1 %12, label %13, label %41, !dbg !184

13:                                               ; preds = %1
    #dbg_declare(ptr %4, !185, !DIExpression(), !188)
  store i32 0, ptr %4, align 4, !dbg !188
  br label %14, !dbg !189

14:                                               ; preds = %37, %13
  %15 = load i32, ptr %4, align 4, !dbg !190
  %16 = icmp ult i32 %15, 3, !dbg !192
  br i1 %16, label %17, label %40, !dbg !193

17:                                               ; preds = %14
    #dbg_declare(ptr %5, !194, !DIExpression(), !196)
  %18 = load i32, ptr %4, align 4, !dbg !197
  %19 = getelementptr inbounds [3 x ptr], ptr @g_points, i32 0, i32 %18, !dbg !198
  %20 = load ptr, ptr %19, align 4, !dbg !198
  store ptr %20, ptr %5, align 4, !dbg !196
  %21 = load ptr, ptr %5, align 4, !dbg !199
  %22 = getelementptr inbounds %struct.point_s, ptr %21, i32 0, i32 0, !dbg !200
  store i32 1, ptr %22, align 4, !dbg !201
  %23 = load ptr, ptr %5, align 4, !dbg !202
  %24 = getelementptr inbounds %struct.point_s, ptr %23, i32 0, i32 1, !dbg !203
  store i32 1, ptr %24, align 4, !dbg !204
  call void @verification_loop_begin(), !dbg !205
  br label %25, !dbg !205

25:                                               ; preds = %35, %17
  call void @verification_spin_start(), !dbg !207
  %26 = load ptr, ptr %5, align 4, !dbg !207
  %27 = call i32 @bounded_spsc_enq(ptr noundef @g_queue, ptr noundef %26), !dbg !207
  %28 = icmp ne i32 %27, 0, !dbg !207
  br i1 %28, label %29, label %30, !dbg !207

29:                                               ; preds = %25
  br label %31, !dbg !207

30:                                               ; preds = %25
  call void @verification_spin_end(i32 noundef 1), !dbg !207
  br label %31, !dbg !207

31:                                               ; preds = %30, %29
  %32 = phi i32 [ 1, %29 ], [ 0, %30 ], !dbg !207
  %33 = icmp ne i32 %32, 0, !dbg !205
  br i1 %33, label %34, label %36, !dbg !205

34:                                               ; preds = %31
  br label %35, !dbg !205

35:                                               ; preds = %34
  call void @verification_spin_end(i32 noundef 0), !dbg !207
  br label %25, !dbg !207, !llvm.loop !209

36:                                               ; preds = %31
  br label %37, !dbg !212

37:                                               ; preds = %36
  %38 = load i32, ptr %4, align 4, !dbg !213
  %39 = add i32 %38, 1, !dbg !213
  store i32 %39, ptr %4, align 4, !dbg !213
  br label %14, !dbg !214, !llvm.loop !215

40:                                               ; preds = %14
  br label %85, !dbg !217

41:                                               ; preds = %1
    #dbg_declare(ptr %6, !218, !DIExpression(), !222)
  store i32 0, ptr %6, align 4, !dbg !222
  br label %42, !dbg !223

42:                                               ; preds = %81, %41
  %43 = load i32, ptr %6, align 4, !dbg !224
  %44 = icmp slt i32 %43, 3, !dbg !226
  br i1 %44, label %45, label %84, !dbg !227

45:                                               ; preds = %42
    #dbg_declare(ptr %7, !228, !DIExpression(), !230)
  store ptr null, ptr %7, align 4, !dbg !230
  call void @verification_loop_begin(), !dbg !231
  br label %46, !dbg !231

46:                                               ; preds = %55, %45
  call void @verification_spin_start(), !dbg !233
  %47 = call i32 @bounded_spsc_deq(ptr noundef @g_queue, ptr noundef %7), !dbg !233
  %48 = icmp ne i32 %47, 0, !dbg !233
  br i1 %48, label %49, label %50, !dbg !233

49:                                               ; preds = %46
  br label %51, !dbg !233

50:                                               ; preds = %46
  call void @verification_spin_end(i32 noundef 1), !dbg !233
  br label %51, !dbg !233

51:                                               ; preds = %50, %49
  %52 = phi i32 [ 1, %49 ], [ 0, %50 ], !dbg !233
  %53 = icmp ne i32 %52, 0, !dbg !231
  br i1 %53, label %54, label %56, !dbg !231

54:                                               ; preds = %51
  br label %55, !dbg !231

55:                                               ; preds = %54
  call void @verification_spin_end(i32 noundef 0), !dbg !233
  br label %46, !dbg !233, !llvm.loop !235

56:                                               ; preds = %51
    #dbg_declare(ptr %8, !237, !DIExpression(), !238)
  %57 = load ptr, ptr %7, align 4, !dbg !239
  store ptr %57, ptr %8, align 4, !dbg !238
  %58 = load ptr, ptr %8, align 4, !dbg !240
  %59 = icmp ne ptr %58, null, !dbg !240
  br i1 %59, label %60, label %79, !dbg !242

60:                                               ; preds = %56
  %61 = load ptr, ptr %8, align 4, !dbg !243
  %62 = getelementptr inbounds %struct.point_s, ptr %61, i32 0, i32 0, !dbg !243
  %63 = load i32, ptr %62, align 4, !dbg !243
  %64 = load ptr, ptr %8, align 4, !dbg !243
  %65 = getelementptr inbounds %struct.point_s, ptr %64, i32 0, i32 1, !dbg !243
  %66 = load i32, ptr %65, align 4, !dbg !243
  %67 = icmp eq i32 %63, %66, !dbg !243
  br i1 %67, label %68, label %69, !dbg !247

68:                                               ; preds = %60
  br label %70, !dbg !247

69:                                               ; preds = %60
  call void @__assert_fail(ptr noundef @.str, ptr noundef @.str.1, i32 noundef 49, ptr noundef @__PRETTY_FUNCTION__.run) #5, !dbg !243
  unreachable, !dbg !243

70:                                               ; preds = %68
  %71 = load ptr, ptr %8, align 4, !dbg !248
  %72 = getelementptr inbounds %struct.point_s, ptr %71, i32 0, i32 0, !dbg !248
  %73 = load i32, ptr %72, align 4, !dbg !248
  %74 = icmp eq i32 %73, 1, !dbg !248
  br i1 %74, label %75, label %76, !dbg !251

75:                                               ; preds = %70
  br label %77, !dbg !251

76:                                               ; preds = %70
  call void @__assert_fail(ptr noundef @.str.2, ptr noundef @.str.1, i32 noundef 50, ptr noundef @__PRETTY_FUNCTION__.run) #5, !dbg !248
  unreachable, !dbg !248

77:                                               ; preds = %75
  %78 = load ptr, ptr %8, align 4, !dbg !252
  call void @free(ptr noundef %78) #6, !dbg !253
  br label %80, !dbg !254

79:                                               ; preds = %56
  call void @__assert_fail(ptr noundef @.str.3, ptr noundef @.str.1, i32 noundef 53, ptr noundef @__PRETTY_FUNCTION__.run) #5, !dbg !255
  unreachable, !dbg !255

80:                                               ; preds = %77
  br label %81, !dbg !259

81:                                               ; preds = %80
  %82 = load i32, ptr %6, align 4, !dbg !260
  %83 = add nsw i32 %82, 1, !dbg !260
  store i32 %83, ptr %6, align 4, !dbg !260
  br label %42, !dbg !261, !llvm.loop !262

84:                                               ; preds = %42
  br label %85

85:                                               ; preds = %84, %40
  ret ptr null, !dbg !264
}

; Function Attrs: noinline nounwind optnone
define internal void @verification_loop_begin() #0 !dbg !265 {
  ret void, !dbg !269
}

; Function Attrs: noinline nounwind optnone
define internal void @verification_spin_start() #0 !dbg !270 {
  ret void, !dbg !271
}

; Function Attrs: noinline nounwind optnone
define internal i32 @bounded_spsc_enq(ptr noundef %0, ptr noundef %1) #0 !dbg !272 {
  %3 = alloca i32, align 4
  %4 = alloca ptr, align 4
  %5 = alloca ptr, align 4
  %6 = alloca i32, align 4
  %7 = alloca i32, align 4
  store ptr %0, ptr %4, align 4
    #dbg_declare(ptr %4, !277, !DIExpression(), !278)
  store ptr %1, ptr %5, align 4
    #dbg_declare(ptr %5, !279, !DIExpression(), !280)
  %8 = load ptr, ptr %4, align 4, !dbg !281
  %9 = icmp ne ptr %8, null, !dbg !281
  br i1 %9, label %10, label %12, !dbg !281

10:                                               ; preds = %2
  br i1 true, label %11, label %12, !dbg !284

11:                                               ; preds = %10
  br label %13, !dbg !284

12:                                               ; preds = %10, %2
  call void @__assert_fail(ptr noundef @.str.6, ptr noundef @.str.7, i32 noundef 66, ptr noundef @__PRETTY_FUNCTION__.bounded_spsc_enq) #5, !dbg !281
  unreachable, !dbg !281

13:                                               ; preds = %11
  %14 = load ptr, ptr %5, align 4, !dbg !285
  %15 = icmp ne ptr %14, null, !dbg !285
  br i1 %15, label %16, label %18, !dbg !285

16:                                               ; preds = %13
  br i1 true, label %17, label %18, !dbg !288

17:                                               ; preds = %16
  br label %19, !dbg !288

18:                                               ; preds = %16, %13
  call void @__assert_fail(ptr noundef @.str.9, ptr noundef @.str.7, i32 noundef 67, ptr noundef @__PRETTY_FUNCTION__.bounded_spsc_enq) #5, !dbg !285
  unreachable, !dbg !285

19:                                               ; preds = %17
    #dbg_declare(ptr %6, !289, !DIExpression(), !290)
  %20 = load ptr, ptr %4, align 4, !dbg !291
  %21 = getelementptr inbounds %struct.bounded_spsc_t, ptr %20, i32 0, i32 2, !dbg !292
  %22 = call i32 @vatomic32_read_rlx(ptr noundef %21), !dbg !293
  store i32 %22, ptr %6, align 4, !dbg !290
    #dbg_declare(ptr %7, !294, !DIExpression(), !295)
  %23 = load ptr, ptr %4, align 4, !dbg !296
  %24 = getelementptr inbounds %struct.bounded_spsc_t, ptr %23, i32 0, i32 1, !dbg !297
  %25 = call i32 @vatomic32_read_rlx(ptr noundef %24), !dbg !298
  store i32 %25, ptr %7, align 4, !dbg !295
  %26 = load i32, ptr %6, align 4, !dbg !299
  %27 = load i32, ptr %7, align 4, !dbg !301
  %28 = sub i32 %26, %27, !dbg !302
  %29 = load ptr, ptr %4, align 4, !dbg !303
  %30 = getelementptr inbounds %struct.bounded_spsc_t, ptr %29, i32 0, i32 3, !dbg !304
  %31 = load i32, ptr %30, align 4, !dbg !304
  %32 = icmp eq i32 %28, %31, !dbg !305
  br i1 %32, label %33, label %34, !dbg !306

33:                                               ; preds = %19
  store i32 1, ptr %3, align 4, !dbg !307
  br label %49, !dbg !307

34:                                               ; preds = %19
  %35 = load ptr, ptr %5, align 4, !dbg !309
  %36 = load ptr, ptr %4, align 4, !dbg !310
  %37 = getelementptr inbounds %struct.bounded_spsc_t, ptr %36, i32 0, i32 0, !dbg !311
  %38 = load ptr, ptr %37, align 4, !dbg !311
  %39 = load i32, ptr %6, align 4, !dbg !312
  %40 = load ptr, ptr %4, align 4, !dbg !313
  %41 = getelementptr inbounds %struct.bounded_spsc_t, ptr %40, i32 0, i32 3, !dbg !314
  %42 = load i32, ptr %41, align 4, !dbg !314
  %43 = urem i32 %39, %42, !dbg !315
  %44 = getelementptr inbounds ptr, ptr %38, i32 %43, !dbg !310
  store ptr %35, ptr %44, align 4, !dbg !316
  %45 = load ptr, ptr %4, align 4, !dbg !317
  %46 = getelementptr inbounds %struct.bounded_spsc_t, ptr %45, i32 0, i32 2, !dbg !318
  %47 = load i32, ptr %6, align 4, !dbg !319
  %48 = add i32 %47, 1, !dbg !320
  call void @vatomic32_write_rel(ptr noundef %46, i32 noundef %48), !dbg !321
  store i32 0, ptr %3, align 4, !dbg !322
  br label %49, !dbg !322

49:                                               ; preds = %34, %33
  %50 = load i32, ptr %3, align 4, !dbg !323
  ret i32 %50, !dbg !323
}

; Function Attrs: noinline nounwind optnone
define internal void @verification_spin_end(i32 noundef %0) #0 !dbg !324 {
  %2 = alloca i32, align 4
  store i32 %0, ptr %2, align 4
    #dbg_declare(ptr %2, !327, !DIExpression(), !328)
  ret void, !dbg !329
}

; Function Attrs: noinline nounwind optnone
define internal i32 @bounded_spsc_deq(ptr noundef %0, ptr noundef %1) #0 !dbg !330 {
  %3 = alloca i32, align 4
  %4 = alloca ptr, align 4
  %5 = alloca ptr, align 4
  %6 = alloca i32, align 4
  %7 = alloca i32, align 4
  store ptr %0, ptr %4, align 4
    #dbg_declare(ptr %4, !333, !DIExpression(), !334)
  store ptr %1, ptr %5, align 4
    #dbg_declare(ptr %5, !335, !DIExpression(), !336)
  %8 = load ptr, ptr %4, align 4, !dbg !337
  %9 = icmp ne ptr %8, null, !dbg !337
  br i1 %9, label %10, label %12, !dbg !337

10:                                               ; preds = %2
  br i1 true, label %11, label %12, !dbg !340

11:                                               ; preds = %10
  br label %13, !dbg !340

12:                                               ; preds = %10, %2
  call void @__assert_fail(ptr noundef @.str.6, ptr noundef @.str.7, i32 noundef 94, ptr noundef @__PRETTY_FUNCTION__.bounded_spsc_deq) #5, !dbg !337
  unreachable, !dbg !337

13:                                               ; preds = %11
  %14 = load ptr, ptr %5, align 4, !dbg !341
  %15 = icmp ne ptr %14, null, !dbg !341
  br i1 %15, label %16, label %18, !dbg !341

16:                                               ; preds = %13
  br i1 true, label %17, label %18, !dbg !344

17:                                               ; preds = %16
  br label %19, !dbg !344

18:                                               ; preds = %16, %13
  call void @__assert_fail(ptr noundef @.str.9, ptr noundef @.str.7, i32 noundef 95, ptr noundef @__PRETTY_FUNCTION__.bounded_spsc_deq) #5, !dbg !341
  unreachable, !dbg !341

19:                                               ; preds = %17
    #dbg_declare(ptr %6, !345, !DIExpression(), !346)
  %20 = load ptr, ptr %4, align 4, !dbg !347
  %21 = getelementptr inbounds %struct.bounded_spsc_t, ptr %20, i32 0, i32 1, !dbg !348
  %22 = call i32 @vatomic32_read_rlx(ptr noundef %21), !dbg !349
  store i32 %22, ptr %6, align 4, !dbg !346
    #dbg_declare(ptr %7, !350, !DIExpression(), !351)
  %23 = load ptr, ptr %4, align 4, !dbg !352
  %24 = getelementptr inbounds %struct.bounded_spsc_t, ptr %23, i32 0, i32 2, !dbg !353
  %25 = call i32 @vatomic32_read_acq(ptr noundef %24), !dbg !354
  store i32 %25, ptr %7, align 4, !dbg !351
  %26 = load i32, ptr %7, align 4, !dbg !355
  %27 = load i32, ptr %6, align 4, !dbg !357
  %28 = sub i32 %26, %27, !dbg !358
  %29 = icmp eq i32 %28, 0, !dbg !359
  br i1 %29, label %30, label %31, !dbg !360

30:                                               ; preds = %19
  store i32 2, ptr %3, align 4, !dbg !361
  br label %47, !dbg !361

31:                                               ; preds = %19
  %32 = load ptr, ptr %4, align 4, !dbg !363
  %33 = getelementptr inbounds %struct.bounded_spsc_t, ptr %32, i32 0, i32 0, !dbg !364
  %34 = load ptr, ptr %33, align 4, !dbg !364
  %35 = load i32, ptr %6, align 4, !dbg !365
  %36 = load ptr, ptr %4, align 4, !dbg !366
  %37 = getelementptr inbounds %struct.bounded_spsc_t, ptr %36, i32 0, i32 3, !dbg !367
  %38 = load i32, ptr %37, align 4, !dbg !367
  %39 = urem i32 %35, %38, !dbg !368
  %40 = getelementptr inbounds ptr, ptr %34, i32 %39, !dbg !363
  %41 = load ptr, ptr %40, align 4, !dbg !363
  %42 = load ptr, ptr %5, align 4, !dbg !369
  store ptr %41, ptr %42, align 4, !dbg !370
  %43 = load ptr, ptr %4, align 4, !dbg !371
  %44 = getelementptr inbounds %struct.bounded_spsc_t, ptr %43, i32 0, i32 1, !dbg !372
  %45 = load i32, ptr %6, align 4, !dbg !373
  %46 = add i32 %45, 1, !dbg !374
  call void @vatomic32_write_rel(ptr noundef %44, i32 noundef %46), !dbg !375
  store i32 0, ptr %3, align 4, !dbg !376
  br label %47, !dbg !376

47:                                               ; preds = %31, %30
  %48 = load i32, ptr %3, align 4, !dbg !377
  ret i32 %48, !dbg !377
}

; Function Attrs: cold noreturn nounwind
declare void @__assert_fail(ptr noundef, ptr noundef, i32 noundef, ptr noundef) #1

; Function Attrs: nounwind
declare void @free(ptr noundef) #2

; Function Attrs: noinline nounwind optnone
define dso_local i32 @main() #0 !dbg !378 {
  %1 = alloca i32, align 4
  %2 = alloca i32, align 4
  store i32 0, ptr %1, align 4
  call void @bounded_spsc_init(ptr noundef @g_queue, ptr noundef @g_buf, i32 noundef 2), !dbg !381
    #dbg_declare(ptr %2, !382, !DIExpression(), !384)
  store i32 0, ptr %2, align 4, !dbg !384
  br label %3, !dbg !385

3:                                                ; preds = %16, %0
  %4 = load i32, ptr %2, align 4, !dbg !386
  %5 = icmp ult i32 %4, 3, !dbg !388
  br i1 %5, label %6, label %19, !dbg !389

6:                                                ; preds = %3
  %7 = call noalias ptr @malloc(i32 noundef 8) #7, !dbg !390
  %8 = load i32, ptr %2, align 4, !dbg !392
  %9 = getelementptr inbounds [3 x ptr], ptr @g_points, i32 0, i32 %8, !dbg !393
  store ptr %7, ptr %9, align 4, !dbg !394
  %10 = load i32, ptr %2, align 4, !dbg !395
  %11 = getelementptr inbounds [3 x ptr], ptr @g_points, i32 0, i32 %10, !dbg !397
  %12 = load ptr, ptr %11, align 4, !dbg !397
  %13 = icmp eq ptr %12, null, !dbg !398
  br i1 %13, label %14, label %15, !dbg !399

14:                                               ; preds = %6
  call void @__assert_fail(ptr noundef @.str.4, ptr noundef @.str.1, i32 noundef 67, ptr noundef @__PRETTY_FUNCTION__.main) #5, !dbg !400
  unreachable, !dbg !400

15:                                               ; preds = %6
  br label %16, !dbg !404

16:                                               ; preds = %15
  %17 = load i32, ptr %2, align 4, !dbg !405
  %18 = add i32 %17, 1, !dbg !405
  store i32 %18, ptr %2, align 4, !dbg !405
  br label %3, !dbg !406, !llvm.loop !407

19:                                               ; preds = %3
  call void @launch_threads(i32 noundef 2, ptr noundef @run), !dbg !409
  ret i32 0, !dbg !410
}

; Function Attrs: noinline nounwind optnone
define internal void @bounded_spsc_init(ptr noundef %0, ptr noundef %1, i32 noundef %2) #0 !dbg !411 {
  %4 = alloca ptr, align 4
  %5 = alloca ptr, align 4
  %6 = alloca i32, align 4
  store ptr %0, ptr %4, align 4
    #dbg_declare(ptr %4, !414, !DIExpression(), !415)
  store ptr %1, ptr %5, align 4
    #dbg_declare(ptr %5, !416, !DIExpression(), !417)
  store i32 %2, ptr %6, align 4
    #dbg_declare(ptr %6, !418, !DIExpression(), !419)
  %7 = load ptr, ptr %5, align 4, !dbg !420
  %8 = icmp ne ptr %7, null, !dbg !420
  br i1 %8, label %9, label %11, !dbg !420

9:                                                ; preds = %3
  br i1 true, label %10, label %11, !dbg !423

10:                                               ; preds = %9
  br label %12, !dbg !423

11:                                               ; preds = %9, %3
  call void @__assert_fail(ptr noundef @.str.11, ptr noundef @.str.7, i32 noundef 45, ptr noundef @__PRETTY_FUNCTION__.bounded_spsc_init) #5, !dbg !420
  unreachable, !dbg !420

12:                                               ; preds = %10
  %13 = load i32, ptr %6, align 4, !dbg !424
  %14 = icmp ne i32 %13, 0, !dbg !424
  br i1 %14, label %15, label %17, !dbg !424

15:                                               ; preds = %12
  br i1 true, label %16, label %17, !dbg !427

16:                                               ; preds = %15
  br label %18, !dbg !427

17:                                               ; preds = %15, %12
  call void @__assert_fail(ptr noundef @.str.13, ptr noundef @.str.7, i32 noundef 46, ptr noundef @__PRETTY_FUNCTION__.bounded_spsc_init) #5, !dbg !424
  unreachable, !dbg !424

18:                                               ; preds = %16
  %19 = load ptr, ptr %5, align 4, !dbg !428
  %20 = load ptr, ptr %4, align 4, !dbg !429
  %21 = getelementptr inbounds %struct.bounded_spsc_t, ptr %20, i32 0, i32 0, !dbg !430
  store ptr %19, ptr %21, align 4, !dbg !431
  %22 = load i32, ptr %6, align 4, !dbg !432
  %23 = load ptr, ptr %4, align 4, !dbg !433
  %24 = getelementptr inbounds %struct.bounded_spsc_t, ptr %23, i32 0, i32 3, !dbg !434
  store i32 %22, ptr %24, align 4, !dbg !435
  %25 = load ptr, ptr %4, align 4, !dbg !436
  %26 = getelementptr inbounds %struct.bounded_spsc_t, ptr %25, i32 0, i32 1, !dbg !437
  call void @vatomic32_init(ptr noundef %26, i32 noundef 0), !dbg !438
  %27 = load ptr, ptr %4, align 4, !dbg !439
  %28 = getelementptr inbounds %struct.bounded_spsc_t, ptr %27, i32 0, i32 2, !dbg !440
  call void @vatomic32_init(ptr noundef %28, i32 noundef 0), !dbg !441
  ret void, !dbg !442
}

; Function Attrs: nounwind allocsize(0)
declare noalias ptr @malloc(i32 noundef) #3

; Function Attrs: noinline nounwind optnone
define internal void @launch_threads(i32 noundef %0, ptr noundef %1) #0 !dbg !443 {
  %3 = alloca i32, align 4
  %4 = alloca ptr, align 4
  %5 = alloca ptr, align 4
  store i32 %0, ptr %3, align 4
    #dbg_declare(ptr %3, !446, !DIExpression(), !447)
  store ptr %1, ptr %4, align 4
    #dbg_declare(ptr %4, !448, !DIExpression(), !449)
    #dbg_declare(ptr %5, !450, !DIExpression(), !451)
  %6 = load i32, ptr %3, align 4, !dbg !452
  %7 = mul i32 16, %6, !dbg !453
  %8 = call noalias ptr @malloc(i32 noundef %7) #7, !dbg !454
  store ptr %8, ptr %5, align 4, !dbg !451
  %9 = load ptr, ptr %5, align 4, !dbg !455
  %10 = load i32, ptr %3, align 4, !dbg !456
  %11 = load ptr, ptr %4, align 4, !dbg !457
  call void @create_threads(ptr noundef %9, i32 noundef %10, ptr noundef %11, i1 noundef zeroext true), !dbg !458
  %12 = load ptr, ptr %5, align 4, !dbg !459
  %13 = load i32, ptr %3, align 4, !dbg !460
  call void @await_threads(ptr noundef %12, i32 noundef %13), !dbg !461
  %14 = load ptr, ptr %5, align 4, !dbg !462
  call void @free(ptr noundef %14) #6, !dbg !463
  ret void, !dbg !464
}

; Function Attrs: noinline nounwind optnone
define internal i32 @vatomic32_read_rlx(ptr noundef %0) #0 !dbg !465 {
  %2 = alloca ptr, align 4
  %3 = alloca i32, align 4
  %4 = alloca i32, align 4
  store ptr %0, ptr %2, align 4
    #dbg_declare(ptr %2, !470, !DIExpression(), !471)
  call void asm sideeffect "", "~{memory}"() #6, !dbg !472, !srcloc !473
    #dbg_declare(ptr %3, !474, !DIExpression(), !475)
  %5 = load ptr, ptr %2, align 4, !dbg !476
  %6 = getelementptr inbounds %struct.vatomic32_s, ptr %5, i32 0, i32 0, !dbg !477
  %7 = load atomic i32, ptr %6 monotonic, align 4, !dbg !478
  store i32 %7, ptr %4, align 4, !dbg !478
  %8 = load i32, ptr %4, align 4, !dbg !478
  store i32 %8, ptr %3, align 4, !dbg !475
  call void asm sideeffect "", "~{memory}"() #6, !dbg !479, !srcloc !480
  %9 = load i32, ptr %3, align 4, !dbg !481
  ret i32 %9, !dbg !482
}

; Function Attrs: noinline nounwind optnone
define internal void @vatomic32_write_rel(ptr noundef %0, i32 noundef %1) #0 !dbg !483 {
  %3 = alloca ptr, align 4
  %4 = alloca i32, align 4
  %5 = alloca i32, align 4
  store ptr %0, ptr %3, align 4
    #dbg_declare(ptr %3, !486, !DIExpression(), !487)
  store i32 %1, ptr %4, align 4
    #dbg_declare(ptr %4, !488, !DIExpression(), !489)
  call void asm sideeffect "", "~{memory}"() #6, !dbg !490, !srcloc !491
  %6 = load ptr, ptr %3, align 4, !dbg !492
  %7 = getelementptr inbounds %struct.vatomic32_s, ptr %6, i32 0, i32 0, !dbg !493
  %8 = load i32, ptr %4, align 4, !dbg !494
  store i32 %8, ptr %5, align 4, !dbg !495
  %9 = load i32, ptr %5, align 4, !dbg !495
  store atomic i32 %9, ptr %7 release, align 4, !dbg !495
  call void asm sideeffect "", "~{memory}"() #6, !dbg !496, !srcloc !497
  ret void, !dbg !498
}

; Function Attrs: noinline nounwind optnone
define internal i32 @vatomic32_read_acq(ptr noundef %0) #0 !dbg !499 {
  %2 = alloca ptr, align 4
  %3 = alloca i32, align 4
  %4 = alloca i32, align 4
  store ptr %0, ptr %2, align 4
    #dbg_declare(ptr %2, !500, !DIExpression(), !501)
  call void asm sideeffect "", "~{memory}"() #6, !dbg !502, !srcloc !503
    #dbg_declare(ptr %3, !504, !DIExpression(), !505)
  %5 = load ptr, ptr %2, align 4, !dbg !506
  %6 = getelementptr inbounds %struct.vatomic32_s, ptr %5, i32 0, i32 0, !dbg !507
  %7 = load atomic i32, ptr %6 acquire, align 4, !dbg !508
  store i32 %7, ptr %4, align 4, !dbg !508
  %8 = load i32, ptr %4, align 4, !dbg !508
  store i32 %8, ptr %3, align 4, !dbg !505
  call void asm sideeffect "", "~{memory}"() #6, !dbg !509, !srcloc !510
  %9 = load i32, ptr %3, align 4, !dbg !511
  ret i32 %9, !dbg !512
}

; Function Attrs: noinline nounwind optnone
define internal void @vatomic32_init(ptr noundef %0, i32 noundef %1) #0 !dbg !513 {
  %3 = alloca ptr, align 4
  %4 = alloca i32, align 4
  store ptr %0, ptr %3, align 4
    #dbg_declare(ptr %3, !515, !DIExpression(), !516)
  store i32 %1, ptr %4, align 4
    #dbg_declare(ptr %4, !517, !DIExpression(), !518)
  %5 = load ptr, ptr %3, align 4, !dbg !519
  %6 = load i32, ptr %4, align 4, !dbg !520
  call void @vatomic32_write(ptr noundef %5, i32 noundef %6), !dbg !521
  ret void, !dbg !522
}

; Function Attrs: noinline nounwind optnone
define internal void @vatomic32_write(ptr noundef %0, i32 noundef %1) #0 !dbg !523 {
  %3 = alloca ptr, align 4
  %4 = alloca i32, align 4
  %5 = alloca i32, align 4
  store ptr %0, ptr %3, align 4
    #dbg_declare(ptr %3, !524, !DIExpression(), !525)
  store i32 %1, ptr %4, align 4
    #dbg_declare(ptr %4, !526, !DIExpression(), !527)
  call void asm sideeffect "", "~{memory}"() #6, !dbg !528, !srcloc !529
  %6 = load ptr, ptr %3, align 4, !dbg !530
  %7 = getelementptr inbounds %struct.vatomic32_s, ptr %6, i32 0, i32 0, !dbg !531
  %8 = load i32, ptr %4, align 4, !dbg !532
  store i32 %8, ptr %5, align 4, !dbg !533
  %9 = load i32, ptr %5, align 4, !dbg !533
  store atomic i32 %9, ptr %7 seq_cst, align 4, !dbg !533
  call void asm sideeffect "", "~{memory}"() #6, !dbg !534, !srcloc !535
  ret void, !dbg !536
}

; Function Attrs: noinline nounwind optnone
define internal void @create_threads(ptr noundef %0, i32 noundef %1, ptr noundef %2, i1 noundef zeroext %3) #0 !dbg !537 {
  %5 = alloca ptr, align 4
  %6 = alloca i32, align 4
  %7 = alloca ptr, align 4
  %8 = alloca i8, align 1
  %9 = alloca i32, align 4
  store ptr %0, ptr %5, align 4
    #dbg_declare(ptr %5, !540, !DIExpression(), !541)
  store i32 %1, ptr %6, align 4
    #dbg_declare(ptr %6, !542, !DIExpression(), !543)
  store ptr %2, ptr %7, align 4
    #dbg_declare(ptr %7, !544, !DIExpression(), !545)
  %10 = zext i1 %3 to i8
  store i8 %10, ptr %8, align 1
    #dbg_declare(ptr %8, !546, !DIExpression(), !547)
    #dbg_declare(ptr %9, !548, !DIExpression(), !549)
  store i32 0, ptr %9, align 4, !dbg !549
  store i32 0, ptr %9, align 4, !dbg !550
  br label %11, !dbg !552

11:                                               ; preds = %41, %4
  %12 = load i32, ptr %9, align 4, !dbg !553
  %13 = load i32, ptr %6, align 4, !dbg !555
  %14 = icmp ult i32 %12, %13, !dbg !556
  br i1 %14, label %15, label %44, !dbg !557

15:                                               ; preds = %11
  %16 = load i32, ptr %9, align 4, !dbg !558
  %17 = load ptr, ptr %5, align 4, !dbg !560
  %18 = load i32, ptr %9, align 4, !dbg !561
  %19 = getelementptr inbounds %struct.run_info_t, ptr %17, i32 %18, !dbg !560
  %20 = getelementptr inbounds %struct.run_info_t, ptr %19, i32 0, i32 1, !dbg !562
  store i32 %16, ptr %20, align 4, !dbg !563
  %21 = load ptr, ptr %7, align 4, !dbg !564
  %22 = load ptr, ptr %5, align 4, !dbg !565
  %23 = load i32, ptr %9, align 4, !dbg !566
  %24 = getelementptr inbounds %struct.run_info_t, ptr %22, i32 %23, !dbg !565
  %25 = getelementptr inbounds %struct.run_info_t, ptr %24, i32 0, i32 3, !dbg !567
  store ptr %21, ptr %25, align 4, !dbg !568
  %26 = load i8, ptr %8, align 1, !dbg !569
  %27 = trunc i8 %26 to i1, !dbg !569
  %28 = load ptr, ptr %5, align 4, !dbg !570
  %29 = load i32, ptr %9, align 4, !dbg !571
  %30 = getelementptr inbounds %struct.run_info_t, ptr %28, i32 %29, !dbg !570
  %31 = getelementptr inbounds %struct.run_info_t, ptr %30, i32 0, i32 2, !dbg !572
  %32 = zext i1 %27 to i8, !dbg !573
  store i8 %32, ptr %31, align 4, !dbg !573
  %33 = load ptr, ptr %5, align 4, !dbg !574
  %34 = load i32, ptr %9, align 4, !dbg !575
  %35 = getelementptr inbounds %struct.run_info_t, ptr %33, i32 %34, !dbg !574
  %36 = getelementptr inbounds %struct.run_info_t, ptr %35, i32 0, i32 0, !dbg !576
  %37 = load ptr, ptr %5, align 4, !dbg !577
  %38 = load i32, ptr %9, align 4, !dbg !578
  %39 = getelementptr inbounds %struct.run_info_t, ptr %37, i32 %38, !dbg !577
  %40 = call i32 @pthread_create(ptr noundef %36, ptr noundef null, ptr noundef @common_run, ptr noundef %39) #6, !dbg !579
  br label %41, !dbg !580

41:                                               ; preds = %15
  %42 = load i32, ptr %9, align 4, !dbg !581
  %43 = add i32 %42, 1, !dbg !581
  store i32 %43, ptr %9, align 4, !dbg !581
  br label %11, !dbg !582, !llvm.loop !583

44:                                               ; preds = %11
  ret void, !dbg !585
}

; Function Attrs: noinline nounwind optnone
define internal void @await_threads(ptr noundef %0, i32 noundef %1) #0 !dbg !586 {
  %3 = alloca ptr, align 4
  %4 = alloca i32, align 4
  %5 = alloca i32, align 4
  store ptr %0, ptr %3, align 4
    #dbg_declare(ptr %3, !589, !DIExpression(), !590)
  store i32 %1, ptr %4, align 4
    #dbg_declare(ptr %4, !591, !DIExpression(), !592)
    #dbg_declare(ptr %5, !593, !DIExpression(), !594)
  store i32 0, ptr %5, align 4, !dbg !594
  store i32 0, ptr %5, align 4, !dbg !595
  br label %6, !dbg !597

6:                                                ; preds = %17, %2
  %7 = load i32, ptr %5, align 4, !dbg !598
  %8 = load i32, ptr %4, align 4, !dbg !600
  %9 = icmp ult i32 %7, %8, !dbg !601
  br i1 %9, label %10, label %20, !dbg !602

10:                                               ; preds = %6
  %11 = load ptr, ptr %3, align 4, !dbg !603
  %12 = load i32, ptr %5, align 4, !dbg !605
  %13 = getelementptr inbounds %struct.run_info_t, ptr %11, i32 %12, !dbg !603
  %14 = getelementptr inbounds %struct.run_info_t, ptr %13, i32 0, i32 0, !dbg !606
  %15 = load i32, ptr %14, align 4, !dbg !606
  %16 = call i32 @pthread_join(i32 noundef %15, ptr noundef null), !dbg !607
  br label %17, !dbg !608

17:                                               ; preds = %10
  %18 = load i32, ptr %5, align 4, !dbg !609
  %19 = add i32 %18, 1, !dbg !609
  store i32 %19, ptr %5, align 4, !dbg !609
  br label %6, !dbg !610, !llvm.loop !611

20:                                               ; preds = %6
  ret void, !dbg !613
}

; Function Attrs: nounwind
declare i32 @pthread_create(ptr noundef, ptr noundef, ptr noundef, ptr noundef) #2

; Function Attrs: noinline nounwind optnone
define internal ptr @common_run(ptr noundef %0) #0 !dbg !614 {
  %2 = alloca ptr, align 4
  %3 = alloca ptr, align 4
  store ptr %0, ptr %2, align 4
    #dbg_declare(ptr %2, !615, !DIExpression(), !616)
    #dbg_declare(ptr %3, !617, !DIExpression(), !618)
  %4 = load ptr, ptr %2, align 4, !dbg !619
  store ptr %4, ptr %3, align 4, !dbg !618
  %5 = load ptr, ptr %3, align 4, !dbg !620
  %6 = getelementptr inbounds %struct.run_info_t, ptr %5, i32 0, i32 2, !dbg !622
  %7 = load i8, ptr %6, align 4, !dbg !622
  %8 = trunc i8 %7 to i1, !dbg !622
  br i1 %8, label %9, label %13, !dbg !623

9:                                                ; preds = %1
  %10 = load ptr, ptr %3, align 4, !dbg !624
  %11 = getelementptr inbounds %struct.run_info_t, ptr %10, i32 0, i32 1, !dbg !625
  %12 = load i32, ptr %11, align 4, !dbg !625
  call void @set_cpu_affinity(i32 noundef %12), !dbg !626
  br label %13, !dbg !626

13:                                               ; preds = %9, %1
  %14 = load ptr, ptr %3, align 4, !dbg !627
  %15 = getelementptr inbounds %struct.run_info_t, ptr %14, i32 0, i32 3, !dbg !628
  %16 = load ptr, ptr %15, align 4, !dbg !628
  %17 = load ptr, ptr %3, align 4, !dbg !629
  %18 = getelementptr inbounds %struct.run_info_t, ptr %17, i32 0, i32 1, !dbg !630
  %19 = load i32, ptr %18, align 4, !dbg !630
  %20 = inttoptr i32 %19 to ptr, !dbg !631
  %21 = call ptr %16(ptr noundef %20), !dbg !627
  ret ptr %21, !dbg !632
}

; Function Attrs: noinline nounwind optnone
define internal void @set_cpu_affinity(i32 noundef %0) #0 !dbg !633 {
  %2 = alloca i32, align 4
  store i32 %0, ptr %2, align 4
    #dbg_declare(ptr %2, !636, !DIExpression(), !637)
  br label %3, !dbg !638

3:                                                ; preds = %1
  br label %4, !dbg !639

4:                                                ; preds = %3
  %5 = load i32, ptr %2, align 4, !dbg !641
  br label %6, !dbg !641

6:                                                ; preds = %4
  br label %7, !dbg !643

7:                                                ; preds = %6
  br label %8, !dbg !641

8:                                                ; preds = %7
  br label %9, !dbg !639

9:                                                ; preds = %8
  ret void, !dbg !645
}

declare i32 @pthread_join(i32 noundef, ptr noundef) #4

attributes #0 = { noinline nounwind optnone "frame-pointer"="all" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="generic" "target-features"="+armv7-a,+dsp,+fp64,+vfp2,+vfp2sp,+vfp3d16,+vfp3d16sp,-aes,-d32,-fp-armv8,-fp-armv8d16,-fp-armv8d16sp,-fp-armv8sp,-fp16,-fp16fml,-fullfp16,-neon,-sha2,-thumb-mode,-vfp3,-vfp3sp,-vfp4,-vfp4d16,-vfp4d16sp,-vfp4sp" }
attributes #1 = { cold noreturn nounwind "frame-pointer"="all" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="generic" "target-features"="+armv7-a,+dsp,+fp64,+vfp2,+vfp2sp,+vfp3d16,+vfp3d16sp,-aes,-d32,-fp-armv8,-fp-armv8d16,-fp-armv8d16sp,-fp-armv8sp,-fp16,-fp16fml,-fullfp16,-neon,-sha2,-thumb-mode,-vfp3,-vfp3sp,-vfp4,-vfp4d16,-vfp4d16sp,-vfp4sp" }
attributes #2 = { nounwind "frame-pointer"="all" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="generic" "target-features"="+armv7-a,+dsp,+fp64,+vfp2,+vfp2sp,+vfp3d16,+vfp3d16sp,-aes,-d32,-fp-armv8,-fp-armv8d16,-fp-armv8d16sp,-fp-armv8sp,-fp16,-fp16fml,-fullfp16,-neon,-sha2,-thumb-mode,-vfp3,-vfp3sp,-vfp4,-vfp4d16,-vfp4d16sp,-vfp4sp" }
attributes #3 = { nounwind allocsize(0) "frame-pointer"="all" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="generic" "target-features"="+armv7-a,+dsp,+fp64,+vfp2,+vfp2sp,+vfp3d16,+vfp3d16sp,-aes,-d32,-fp-armv8,-fp-armv8d16,-fp-armv8d16sp,-fp-armv8sp,-fp16,-fp16fml,-fullfp16,-neon,-sha2,-thumb-mode,-vfp3,-vfp3sp,-vfp4,-vfp4d16,-vfp4d16sp,-vfp4sp" }
attributes #4 = { "frame-pointer"="all" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="generic" "target-features"="+armv7-a,+dsp,+fp64,+vfp2,+vfp2sp,+vfp3d16,+vfp3d16sp,-aes,-d32,-fp-armv8,-fp-armv8d16,-fp-armv8d16sp,-fp-armv8sp,-fp16,-fp16fml,-fullfp16,-neon,-sha2,-thumb-mode,-vfp3,-vfp3sp,-vfp4,-vfp4d16,-vfp4d16sp,-vfp4sp" }
attributes #5 = { cold noreturn nounwind }
attributes #6 = { nounwind }
attributes #7 = { nounwind allocsize(0) }

!llvm.dbg.cu = !{!2}
!llvm.module.flags = !{!165, !166, !167, !168, !169, !170, !171}
!llvm.ident = !{!172}

!0 = !DIGlobalVariableExpression(var: !1, expr: !DIExpression())
!1 = distinct !DIGlobalVariable(name: "g_points", scope: !2, file: !24, line: 27, type: !162, isLocal: false, isDefinition: true)
!2 = distinct !DICompileUnit(language: DW_LANG_C11, file: !3, producer: "Debian clang version 19.1.7 (3+b1)", isOptimized: false, runtimeVersion: 0, emissionKind: FullDebug, enums: !4, retainedTypes: !13, globals: !52, splitDebugInlining: false, nameTableKind: None)
!3 = !DIFile(filename: "/opt/libvsync/test/queue/bounded_spsc.c", directory: "/opt/dat3m", checksumkind: CSK_MD5, checksum: "831d4cb2cebb032ec9c6165e5dff19fb")
!4 = !{!5}
!5 = !DICompositeType(tag: DW_TAG_enumeration_type, file: !6, line: 9, baseType: !7, size: 32, elements: !8)
!6 = !DIFile(filename: "libvsync/include/vsync/queue/internal/bounded_ret.h", directory: "/opt", checksumkind: CSK_MD5, checksum: "7f91f7bb79cf6944507caf74a704b2fe")
!7 = !DIBasicType(name: "unsigned int", size: 32, encoding: DW_ATE_unsigned)
!8 = !{!9, !10, !11, !12}
!9 = !DIEnumerator(name: "QUEUE_BOUNDED_OK", value: 0)
!10 = !DIEnumerator(name: "QUEUE_BOUNDED_FULL", value: 1)
!11 = !DIEnumerator(name: "QUEUE_BOUNDED_EMPTY", value: 2)
!12 = !DIEnumerator(name: "QUEUE_BOUNDED_AGAIN", value: 3)
!13 = !{!14, !18, !21, !22, !28, !34}
!14 = !DIDerivedType(tag: DW_TAG_typedef, name: "vsize_t", file: !15, line: 43, baseType: !16)
!15 = !DIFile(filename: "libvsync/include/vsync/vtypes.h", directory: "/opt", checksumkind: CSK_MD5, checksum: "aaa1f2b109e421984c5d277d9f20f032")
!16 = !DIDerivedType(tag: DW_TAG_typedef, name: "size_t", file: !17, line: 18, baseType: !7)
!17 = !DIFile(filename: "/usr/lib/llvm-19/lib/clang/19/include/__stddef_size_t.h", directory: "", checksumkind: CSK_MD5, checksum: "2c44e821a2b1951cde2eb0fb2e656867")
!18 = !DIDerivedType(tag: DW_TAG_typedef, name: "vuintptr_t", file: !15, line: 37, baseType: !19)
!19 = !DIDerivedType(tag: DW_TAG_typedef, name: "uintptr_t", file: !20, line: 85, baseType: !7)
!20 = !DIFile(filename: "/usr/arm-linux-gnueabihf/include/stdint.h", directory: "", checksumkind: CSK_MD5, checksum: "a010b332c1b55b6d664dc31f0502baaf")
!21 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: null, size: 32)
!22 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !23, size: 32)
!23 = !DIDerivedType(tag: DW_TAG_typedef, name: "point_t", file: !24, line: 21, baseType: !25)
!24 = !DIFile(filename: "libvsync/test/queue/bounded_spsc.c", directory: "/opt", checksumkind: CSK_MD5, checksum: "831d4cb2cebb032ec9c6165e5dff19fb")
!25 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "point_s", file: !24, line: 18, size: 64, elements: !26)
!26 = !{!27, !33}
!27 = !DIDerivedType(tag: DW_TAG_member, name: "x", scope: !25, file: !24, line: 19, baseType: !28, size: 32)
!28 = !DIDerivedType(tag: DW_TAG_typedef, name: "vuint32_t", file: !15, line: 35, baseType: !29)
!29 = !DIDerivedType(tag: DW_TAG_typedef, name: "uint32_t", file: !30, line: 26, baseType: !31)
!30 = !DIFile(filename: "/usr/arm-linux-gnueabihf/include/bits/stdint-uintn.h", directory: "", checksumkind: CSK_MD5, checksum: "006a4d9ce94ea5734db820ef3fdd4790")
!31 = !DIDerivedType(tag: DW_TAG_typedef, name: "__uint32_t", file: !32, line: 42, baseType: !7)
!32 = !DIFile(filename: "/usr/arm-linux-gnueabihf/include/bits/types.h", directory: "", checksumkind: CSK_MD5, checksum: "0737a53e1b85eab0e0ba9675962d13f4")
!33 = !DIDerivedType(tag: DW_TAG_member, name: "y", scope: !25, file: !24, line: 20, baseType: !28, size: 32, offset: 32)
!34 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !35, size: 32)
!35 = !DIDerivedType(tag: DW_TAG_typedef, name: "run_info_t", file: !36, line: 43, baseType: !37)
!36 = !DIFile(filename: "libvsync/include/test/thread_launcher.h", directory: "/opt", checksumkind: CSK_MD5, checksum: "b7c601797d1d7d211334c35f1a4903ac")
!37 = distinct !DICompositeType(tag: DW_TAG_structure_type, file: !36, line: 38, size: 128, elements: !38)
!38 = !{!39, !43, !44, !47}
!39 = !DIDerivedType(tag: DW_TAG_member, name: "t", scope: !37, file: !36, line: 39, baseType: !40, size: 32)
!40 = !DIDerivedType(tag: DW_TAG_typedef, name: "pthread_t", file: !41, line: 27, baseType: !42)
!41 = !DIFile(filename: "/usr/arm-linux-gnueabihf/include/bits/pthreadtypes.h", directory: "", checksumkind: CSK_MD5, checksum: "8e06fe5d0f3f3d4ee6a7a8929dd2b809")
!42 = !DIBasicType(name: "unsigned long", size: 32, encoding: DW_ATE_unsigned)
!43 = !DIDerivedType(tag: DW_TAG_member, name: "id", scope: !37, file: !36, line: 40, baseType: !14, size: 32, offset: 32)
!44 = !DIDerivedType(tag: DW_TAG_member, name: "assign_me_to_core", scope: !37, file: !36, line: 41, baseType: !45, size: 8, offset: 64)
!45 = !DIDerivedType(tag: DW_TAG_typedef, name: "vbool_t", file: !15, line: 44, baseType: !46)
!46 = !DIBasicType(name: "_Bool", size: 8, encoding: DW_ATE_boolean)
!47 = !DIDerivedType(tag: DW_TAG_member, name: "run_fun", scope: !37, file: !36, line: 42, baseType: !48, size: 32, offset: 96)
!48 = !DIDerivedType(tag: DW_TAG_typedef, name: "thread_fun_t", file: !36, line: 35, baseType: !49)
!49 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !50, size: 32)
!50 = !DISubroutineType(types: !51)
!51 = !{!21, !21}
!52 = !{!53, !59, !64, !70, !75, !77, !82, !87, !92, !108, !0, !110, !115, !120, !125, !130, !132, !134, !139, !142, !147, !152, !157}
!53 = !DIGlobalVariableExpression(var: !54, expr: !DIExpression())
!54 = distinct !DIGlobalVariable(scope: null, file: !24, line: 49, type: !55, isLocal: true, isDefinition: true)
!55 = !DICompositeType(tag: DW_TAG_array_type, baseType: !56, size: 168, elements: !57)
!56 = !DIBasicType(name: "char", size: 8, encoding: DW_ATE_unsigned_char)
!57 = !{!58}
!58 = !DISubrange(count: 21)
!59 = !DIGlobalVariableExpression(var: !60, expr: !DIExpression())
!60 = distinct !DIGlobalVariable(scope: null, file: !24, line: 49, type: !61, isLocal: true, isDefinition: true)
!61 = !DICompositeType(tag: DW_TAG_array_type, baseType: !56, size: 320, elements: !62)
!62 = !{!63}
!63 = !DISubrange(count: 40)
!64 = !DIGlobalVariableExpression(var: !65, expr: !DIExpression())
!65 = distinct !DIGlobalVariable(scope: null, file: !24, line: 49, type: !66, isLocal: true, isDefinition: true)
!66 = !DICompositeType(tag: DW_TAG_array_type, baseType: !67, size: 144, elements: !68)
!67 = !DIDerivedType(tag: DW_TAG_const_type, baseType: !56)
!68 = !{!69}
!69 = !DISubrange(count: 18)
!70 = !DIGlobalVariableExpression(var: !71, expr: !DIExpression())
!71 = distinct !DIGlobalVariable(scope: null, file: !24, line: 50, type: !72, isLocal: true, isDefinition: true)
!72 = !DICompositeType(tag: DW_TAG_array_type, baseType: !56, size: 112, elements: !73)
!73 = !{!74}
!74 = !DISubrange(count: 14)
!75 = !DIGlobalVariableExpression(var: !76, expr: !DIExpression())
!76 = distinct !DIGlobalVariable(scope: null, file: !24, line: 53, type: !55, isLocal: true, isDefinition: true)
!77 = !DIGlobalVariableExpression(var: !78, expr: !DIExpression())
!78 = distinct !DIGlobalVariable(scope: null, file: !24, line: 67, type: !79, isLocal: true, isDefinition: true)
!79 = !DICompositeType(tag: DW_TAG_array_type, baseType: !56, size: 200, elements: !80)
!80 = !{!81}
!81 = !DISubrange(count: 25)
!82 = !DIGlobalVariableExpression(var: !83, expr: !DIExpression())
!83 = distinct !DIGlobalVariable(scope: null, file: !24, line: 67, type: !84, isLocal: true, isDefinition: true)
!84 = !DICompositeType(tag: DW_TAG_array_type, baseType: !67, size: 120, elements: !85)
!85 = !{!86}
!86 = !DISubrange(count: 15)
!87 = !DIGlobalVariableExpression(var: !88, expr: !DIExpression())
!88 = distinct !DIGlobalVariable(name: "g_buf", scope: !2, file: !24, line: 23, type: !89, isLocal: false, isDefinition: true)
!89 = !DICompositeType(tag: DW_TAG_array_type, baseType: !21, size: 64, elements: !90)
!90 = !{!91}
!91 = !DISubrange(count: 2)
!92 = !DIGlobalVariableExpression(var: !93, expr: !DIExpression())
!93 = distinct !DIGlobalVariable(name: "g_queue", scope: !2, file: !24, line: 24, type: !94, isLocal: false, isDefinition: true)
!94 = !DIDerivedType(tag: DW_TAG_typedef, name: "bounded_spsc_t", file: !95, line: 33, baseType: !96)
!95 = !DIFile(filename: "libvsync/include/vsync/queue/bounded_spsc.h", directory: "/opt", checksumkind: CSK_MD5, checksum: "ce625971481aa0d986d34d2410499161")
!96 = distinct !DICompositeType(tag: DW_TAG_structure_type, file: !95, line: 28, size: 128, elements: !97)
!97 = !{!98, !100, !106, !107}
!98 = !DIDerivedType(tag: DW_TAG_member, name: "buf", scope: !96, file: !95, line: 29, baseType: !99, size: 32)
!99 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !21, size: 32)
!100 = !DIDerivedType(tag: DW_TAG_member, name: "head", scope: !96, file: !95, line: 30, baseType: !101, size: 32, align: 32, offset: 32)
!101 = !DIDerivedType(tag: DW_TAG_typedef, name: "vatomic32_t", file: !102, line: 35, baseType: !103)
!102 = !DIFile(filename: "libvsync/include/vsync/atomic/internal/types.h", directory: "/opt", checksumkind: CSK_MD5, checksum: "4649bfff29481cecec17d9044409fd19")
!103 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "vatomic32_s", file: !102, line: 33, size: 32, align: 32, elements: !104)
!104 = !{!105}
!105 = !DIDerivedType(tag: DW_TAG_member, name: "_v", scope: !103, file: !102, line: 34, baseType: !28, size: 32)
!106 = !DIDerivedType(tag: DW_TAG_member, name: "tail", scope: !96, file: !95, line: 31, baseType: !101, size: 32, align: 32, offset: 64)
!107 = !DIDerivedType(tag: DW_TAG_member, name: "size", scope: !96, file: !95, line: 32, baseType: !28, size: 32, offset: 96)
!108 = !DIGlobalVariableExpression(var: !109, expr: !DIExpression())
!109 = distinct !DIGlobalVariable(name: "g_cs_x", scope: !2, file: !24, line: 25, type: !101, isLocal: false, isDefinition: true)
!110 = !DIGlobalVariableExpression(var: !111, expr: !DIExpression())
!111 = distinct !DIGlobalVariable(scope: null, file: !95, line: 66, type: !112, isLocal: true, isDefinition: true)
!112 = !DICompositeType(tag: DW_TAG_array_type, baseType: !56, size: 80, elements: !113)
!113 = !{!114}
!114 = !DISubrange(count: 10)
!115 = !DIGlobalVariableExpression(var: !116, expr: !DIExpression())
!116 = distinct !DIGlobalVariable(scope: null, file: !95, line: 66, type: !117, isLocal: true, isDefinition: true)
!117 = !DICompositeType(tag: DW_TAG_array_type, baseType: !56, size: 136, elements: !118)
!118 = !{!119}
!119 = !DISubrange(count: 17)
!120 = !DIGlobalVariableExpression(var: !121, expr: !DIExpression())
!121 = distinct !DIGlobalVariable(scope: null, file: !95, line: 66, type: !122, isLocal: true, isDefinition: true)
!122 = !DICompositeType(tag: DW_TAG_array_type, baseType: !56, size: 392, elements: !123)
!123 = !{!124}
!124 = !DISubrange(count: 49)
!125 = !DIGlobalVariableExpression(var: !126, expr: !DIExpression())
!126 = distinct !DIGlobalVariable(scope: null, file: !95, line: 66, type: !127, isLocal: true, isDefinition: true)
!127 = !DICompositeType(tag: DW_TAG_array_type, baseType: !67, size: 456, elements: !128)
!128 = !{!129}
!129 = !DISubrange(count: 57)
!130 = !DIGlobalVariableExpression(var: !131, expr: !DIExpression())
!131 = distinct !DIGlobalVariable(scope: null, file: !95, line: 67, type: !112, isLocal: true, isDefinition: true)
!132 = !DIGlobalVariableExpression(var: !133, expr: !DIExpression())
!133 = distinct !DIGlobalVariable(scope: null, file: !95, line: 67, type: !117, isLocal: true, isDefinition: true)
!134 = !DIGlobalVariableExpression(var: !135, expr: !DIExpression())
!135 = distinct !DIGlobalVariable(scope: null, file: !95, line: 94, type: !136, isLocal: true, isDefinition: true)
!136 = !DICompositeType(tag: DW_TAG_array_type, baseType: !67, size: 464, elements: !137)
!137 = !{!138}
!138 = !DISubrange(count: 58)
!139 = !DIGlobalVariableExpression(var: !140, expr: !DIExpression())
!140 = distinct !DIGlobalVariable(scope: null, file: !95, line: 45, type: !141, isLocal: true, isDefinition: true)
!141 = !DICompositeType(tag: DW_TAG_array_type, baseType: !56, size: 120, elements: !85)
!142 = !DIGlobalVariableExpression(var: !143, expr: !DIExpression())
!143 = distinct !DIGlobalVariable(scope: null, file: !95, line: 45, type: !144, isLocal: true, isDefinition: true)
!144 = !DICompositeType(tag: DW_TAG_array_type, baseType: !56, size: 176, elements: !145)
!145 = !{!146}
!146 = !DISubrange(count: 22)
!147 = !DIGlobalVariableExpression(var: !148, expr: !DIExpression())
!148 = distinct !DIGlobalVariable(scope: null, file: !95, line: 45, type: !149, isLocal: true, isDefinition: true)
!149 = !DICompositeType(tag: DW_TAG_array_type, baseType: !67, size: 488, elements: !150)
!150 = !{!151}
!151 = !DISubrange(count: 61)
!152 = !DIGlobalVariableExpression(var: !153, expr: !DIExpression())
!153 = distinct !DIGlobalVariable(scope: null, file: !95, line: 46, type: !154, isLocal: true, isDefinition: true)
!154 = !DICompositeType(tag: DW_TAG_array_type, baseType: !56, size: 152, elements: !155)
!155 = !{!156}
!156 = !DISubrange(count: 19)
!157 = !DIGlobalVariableExpression(var: !158, expr: !DIExpression())
!158 = distinct !DIGlobalVariable(scope: null, file: !95, line: 46, type: !159, isLocal: true, isDefinition: true)
!159 = !DICompositeType(tag: DW_TAG_array_type, baseType: !56, size: 248, elements: !160)
!160 = !{!161}
!161 = !DISubrange(count: 31)
!162 = !DICompositeType(tag: DW_TAG_array_type, baseType: !22, size: 96, elements: !163)
!163 = !{!164}
!164 = !DISubrange(count: 3)
!165 = !{i32 7, !"Dwarf Version", i32 5}
!166 = !{i32 2, !"Debug Info Version", i32 3}
!167 = !{i32 1, !"wchar_size", i32 4}
!168 = !{i32 1, !"min_enum_size", i32 4}
!169 = !{i32 8, !"PIC Level", i32 2}
!170 = !{i32 7, !"PIE Level", i32 2}
!171 = !{i32 7, !"frame-pointer", i32 2}
!172 = !{!"Debian clang version 19.1.7 (3+b1)"}
!173 = distinct !DISubprogram(name: "run", scope: !24, file: !24, line: 30, type: !50, scopeLine: 31, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !2, retainedNodes: !174)
!174 = !{}
!175 = !DILocalVariable(name: "arg", arg: 1, scope: !173, file: !24, line: 30, type: !21)
!176 = !DILocation(line: 30, column: 11, scope: !173)
!177 = !DILocalVariable(name: "tid", scope: !173, file: !24, line: 32, type: !14)
!178 = !DILocation(line: 32, column: 13, scope: !173)
!179 = !DILocation(line: 32, column: 40, scope: !173)
!180 = !DILocation(line: 32, column: 28, scope: !173)
!181 = !DILocation(line: 34, column: 9, scope: !182)
!182 = distinct !DILexicalBlock(scope: !173, file: !24, line: 34, column: 9)
!183 = !DILocation(line: 34, column: 13, scope: !182)
!184 = !DILocation(line: 34, column: 9, scope: !173)
!185 = !DILocalVariable(name: "i", scope: !186, file: !24, line: 35, type: !14)
!186 = distinct !DILexicalBlock(scope: !187, file: !24, line: 35, column: 9)
!187 = distinct !DILexicalBlock(scope: !182, file: !24, line: 34, column: 19)
!188 = !DILocation(line: 35, column: 22, scope: !186)
!189 = !DILocation(line: 35, column: 14, scope: !186)
!190 = !DILocation(line: 35, column: 29, scope: !191)
!191 = distinct !DILexicalBlock(scope: !186, file: !24, line: 35, column: 9)
!192 = !DILocation(line: 35, column: 31, scope: !191)
!193 = !DILocation(line: 35, column: 9, scope: !186)
!194 = !DILocalVariable(name: "point", scope: !195, file: !24, line: 36, type: !22)
!195 = distinct !DILexicalBlock(scope: !191, file: !24, line: 35, column: 46)
!196 = !DILocation(line: 36, column: 22, scope: !195)
!197 = !DILocation(line: 36, column: 39, scope: !195)
!198 = !DILocation(line: 36, column: 30, scope: !195)
!199 = !DILocation(line: 37, column: 13, scope: !195)
!200 = !DILocation(line: 37, column: 20, scope: !195)
!201 = !DILocation(line: 37, column: 28, scope: !195)
!202 = !DILocation(line: 38, column: 13, scope: !195)
!203 = !DILocation(line: 38, column: 20, scope: !195)
!204 = !DILocation(line: 38, column: 28, scope: !195)
!205 = !DILocation(line: 39, column: 13, scope: !206)
!206 = distinct !DILexicalBlock(scope: !195, file: !24, line: 39, column: 13)
!207 = !DILocation(line: 39, column: 13, scope: !208)
!208 = distinct !DILexicalBlock(scope: !206, file: !24, line: 39, column: 13)
!209 = distinct !{!209, !205, !210, !211}
!210 = !DILocation(line: 40, column: 17, scope: !206)
!211 = !{!"llvm.loop.mustprogress"}
!212 = !DILocation(line: 41, column: 9, scope: !195)
!213 = !DILocation(line: 35, column: 42, scope: !191)
!214 = !DILocation(line: 35, column: 9, scope: !191)
!215 = distinct !{!215, !193, !216, !211}
!216 = !DILocation(line: 41, column: 9, scope: !186)
!217 = !DILocation(line: 42, column: 5, scope: !187)
!218 = !DILocalVariable(name: "i", scope: !219, file: !24, line: 43, type: !221)
!219 = distinct !DILexicalBlock(scope: !220, file: !24, line: 43, column: 9)
!220 = distinct !DILexicalBlock(scope: !182, file: !24, line: 42, column: 12)
!221 = !DIBasicType(name: "int", size: 32, encoding: DW_ATE_signed)
!222 = !DILocation(line: 43, column: 18, scope: !219)
!223 = !DILocation(line: 43, column: 14, scope: !219)
!224 = !DILocation(line: 43, column: 25, scope: !225)
!225 = distinct !DILexicalBlock(scope: !219, file: !24, line: 43, column: 9)
!226 = !DILocation(line: 43, column: 27, scope: !225)
!227 = !DILocation(line: 43, column: 9, scope: !219)
!228 = !DILocalVariable(name: "r", scope: !229, file: !24, line: 44, type: !21)
!229 = distinct !DILexicalBlock(scope: !225, file: !24, line: 43, column: 42)
!230 = !DILocation(line: 44, column: 19, scope: !229)
!231 = !DILocation(line: 45, column: 13, scope: !232)
!232 = distinct !DILexicalBlock(scope: !229, file: !24, line: 45, column: 13)
!233 = !DILocation(line: 45, column: 13, scope: !234)
!234 = distinct !DILexicalBlock(scope: !232, file: !24, line: 45, column: 13)
!235 = distinct !{!235, !231, !236, !211}
!236 = !DILocation(line: 46, column: 17, scope: !232)
!237 = !DILocalVariable(name: "point", scope: !229, file: !24, line: 47, type: !22)
!238 = !DILocation(line: 47, column: 22, scope: !229)
!239 = !DILocation(line: 47, column: 41, scope: !229)
!240 = !DILocation(line: 48, column: 17, scope: !241)
!241 = distinct !DILexicalBlock(scope: !229, file: !24, line: 48, column: 17)
!242 = !DILocation(line: 48, column: 17, scope: !229)
!243 = !DILocation(line: 49, column: 17, scope: !244)
!244 = distinct !DILexicalBlock(scope: !245, file: !24, line: 49, column: 17)
!245 = distinct !DILexicalBlock(scope: !246, file: !24, line: 49, column: 17)
!246 = distinct !DILexicalBlock(scope: !241, file: !24, line: 48, column: 24)
!247 = !DILocation(line: 49, column: 17, scope: !245)
!248 = !DILocation(line: 50, column: 17, scope: !249)
!249 = distinct !DILexicalBlock(scope: !250, file: !24, line: 50, column: 17)
!250 = distinct !DILexicalBlock(scope: !246, file: !24, line: 50, column: 17)
!251 = !DILocation(line: 50, column: 17, scope: !250)
!252 = !DILocation(line: 51, column: 22, scope: !246)
!253 = !DILocation(line: 51, column: 17, scope: !246)
!254 = !DILocation(line: 52, column: 13, scope: !246)
!255 = !DILocation(line: 53, column: 17, scope: !256)
!256 = distinct !DILexicalBlock(scope: !257, file: !24, line: 53, column: 17)
!257 = distinct !DILexicalBlock(scope: !258, file: !24, line: 53, column: 17)
!258 = distinct !DILexicalBlock(scope: !241, file: !24, line: 52, column: 20)
!259 = !DILocation(line: 55, column: 9, scope: !229)
!260 = !DILocation(line: 43, column: 38, scope: !225)
!261 = !DILocation(line: 43, column: 9, scope: !225)
!262 = distinct !{!262, !227, !263, !211}
!263 = !DILocation(line: 55, column: 9, scope: !219)
!264 = !DILocation(line: 57, column: 5, scope: !173)
!265 = distinct !DISubprogram(name: "verification_loop_begin", scope: !266, file: !266, line: 28, type: !267, scopeLine: 29, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2)
!266 = !DIFile(filename: "libvsync/include/vsync/common/verify.h", directory: "/opt", checksumkind: CSK_MD5, checksum: "692d84b0ec631f75349f61ab8937035c")
!267 = !DISubroutineType(types: !268)
!268 = !{null}
!269 = !DILocation(line: 31, column: 1, scope: !265)
!270 = distinct !DISubprogram(name: "verification_spin_start", scope: !266, file: !266, line: 33, type: !267, scopeLine: 34, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2)
!271 = !DILocation(line: 36, column: 1, scope: !270)
!272 = distinct !DISubprogram(name: "bounded_spsc_enq", scope: !95, file: !95, line: 64, type: !273, scopeLine: 65, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2, retainedNodes: !174)
!273 = !DISubroutineType(types: !274)
!274 = !{!275, !276, !21}
!275 = !DIDerivedType(tag: DW_TAG_typedef, name: "bounded_ret_t", file: !6, line: 14, baseType: !5)
!276 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !94, size: 32)
!277 = !DILocalVariable(name: "q", arg: 1, scope: !272, file: !95, line: 64, type: !276)
!278 = !DILocation(line: 64, column: 34, scope: !272)
!279 = !DILocalVariable(name: "v", arg: 2, scope: !272, file: !95, line: 64, type: !21)
!280 = !DILocation(line: 64, column: 43, scope: !272)
!281 = !DILocation(line: 66, column: 5, scope: !282)
!282 = distinct !DILexicalBlock(scope: !283, file: !95, line: 66, column: 5)
!283 = distinct !DILexicalBlock(scope: !272, file: !95, line: 66, column: 5)
!284 = !DILocation(line: 66, column: 5, scope: !283)
!285 = !DILocation(line: 67, column: 5, scope: !286)
!286 = distinct !DILexicalBlock(scope: !287, file: !95, line: 67, column: 5)
!287 = distinct !DILexicalBlock(scope: !272, file: !95, line: 67, column: 5)
!288 = !DILocation(line: 67, column: 5, scope: !287)
!289 = !DILocalVariable(name: "tail", scope: !272, file: !95, line: 69, type: !28)
!290 = !DILocation(line: 69, column: 15, scope: !272)
!291 = !DILocation(line: 69, column: 42, scope: !272)
!292 = !DILocation(line: 69, column: 45, scope: !272)
!293 = !DILocation(line: 69, column: 22, scope: !272)
!294 = !DILocalVariable(name: "head", scope: !272, file: !95, line: 70, type: !28)
!295 = !DILocation(line: 70, column: 15, scope: !272)
!296 = !DILocation(line: 70, column: 42, scope: !272)
!297 = !DILocation(line: 70, column: 45, scope: !272)
!298 = !DILocation(line: 70, column: 22, scope: !272)
!299 = !DILocation(line: 72, column: 9, scope: !300)
!300 = distinct !DILexicalBlock(scope: !272, file: !95, line: 72, column: 9)
!301 = !DILocation(line: 72, column: 16, scope: !300)
!302 = !DILocation(line: 72, column: 14, scope: !300)
!303 = !DILocation(line: 72, column: 24, scope: !300)
!304 = !DILocation(line: 72, column: 27, scope: !300)
!305 = !DILocation(line: 72, column: 21, scope: !300)
!306 = !DILocation(line: 72, column: 9, scope: !272)
!307 = !DILocation(line: 73, column: 9, scope: !308)
!308 = distinct !DILexicalBlock(scope: !300, file: !95, line: 72, column: 33)
!309 = !DILocation(line: 76, column: 30, scope: !272)
!310 = !DILocation(line: 76, column: 5, scope: !272)
!311 = !DILocation(line: 76, column: 8, scope: !272)
!312 = !DILocation(line: 76, column: 12, scope: !272)
!313 = !DILocation(line: 76, column: 19, scope: !272)
!314 = !DILocation(line: 76, column: 22, scope: !272)
!315 = !DILocation(line: 76, column: 17, scope: !272)
!316 = !DILocation(line: 76, column: 28, scope: !272)
!317 = !DILocation(line: 77, column: 26, scope: !272)
!318 = !DILocation(line: 77, column: 29, scope: !272)
!319 = !DILocation(line: 77, column: 35, scope: !272)
!320 = !DILocation(line: 77, column: 40, scope: !272)
!321 = !DILocation(line: 77, column: 5, scope: !272)
!322 = !DILocation(line: 79, column: 5, scope: !272)
!323 = !DILocation(line: 80, column: 1, scope: !272)
!324 = distinct !DISubprogram(name: "verification_spin_end", scope: !266, file: !266, line: 38, type: !325, scopeLine: 39, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2, retainedNodes: !174)
!325 = !DISubroutineType(types: !326)
!326 = !{null, !221}
!327 = !DILocalVariable(name: "v", arg: 1, scope: !324, file: !266, line: 38, type: !221)
!328 = !DILocation(line: 38, column: 27, scope: !324)
!329 = !DILocation(line: 41, column: 1, scope: !324)
!330 = distinct !DISubprogram(name: "bounded_spsc_deq", scope: !95, file: !95, line: 92, type: !331, scopeLine: 93, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2, retainedNodes: !174)
!331 = !DISubroutineType(types: !332)
!332 = !{!275, !276, !99}
!333 = !DILocalVariable(name: "q", arg: 1, scope: !330, file: !95, line: 92, type: !276)
!334 = !DILocation(line: 92, column: 34, scope: !330)
!335 = !DILocalVariable(name: "v", arg: 2, scope: !330, file: !95, line: 92, type: !99)
!336 = !DILocation(line: 92, column: 44, scope: !330)
!337 = !DILocation(line: 94, column: 5, scope: !338)
!338 = distinct !DILexicalBlock(scope: !339, file: !95, line: 94, column: 5)
!339 = distinct !DILexicalBlock(scope: !330, file: !95, line: 94, column: 5)
!340 = !DILocation(line: 94, column: 5, scope: !339)
!341 = !DILocation(line: 95, column: 5, scope: !342)
!342 = distinct !DILexicalBlock(scope: !343, file: !95, line: 95, column: 5)
!343 = distinct !DILexicalBlock(scope: !330, file: !95, line: 95, column: 5)
!344 = !DILocation(line: 95, column: 5, scope: !343)
!345 = !DILocalVariable(name: "head", scope: !330, file: !95, line: 97, type: !28)
!346 = !DILocation(line: 97, column: 15, scope: !330)
!347 = !DILocation(line: 97, column: 42, scope: !330)
!348 = !DILocation(line: 97, column: 45, scope: !330)
!349 = !DILocation(line: 97, column: 22, scope: !330)
!350 = !DILocalVariable(name: "tail", scope: !330, file: !95, line: 98, type: !28)
!351 = !DILocation(line: 98, column: 15, scope: !330)
!352 = !DILocation(line: 98, column: 42, scope: !330)
!353 = !DILocation(line: 98, column: 45, scope: !330)
!354 = !DILocation(line: 98, column: 22, scope: !330)
!355 = !DILocation(line: 100, column: 9, scope: !356)
!356 = distinct !DILexicalBlock(scope: !330, file: !95, line: 100, column: 9)
!357 = !DILocation(line: 100, column: 16, scope: !356)
!358 = !DILocation(line: 100, column: 14, scope: !356)
!359 = !DILocation(line: 100, column: 21, scope: !356)
!360 = !DILocation(line: 100, column: 9, scope: !330)
!361 = !DILocation(line: 101, column: 9, scope: !362)
!362 = distinct !DILexicalBlock(scope: !356, file: !95, line: 100, column: 27)
!363 = !DILocation(line: 104, column: 10, scope: !330)
!364 = !DILocation(line: 104, column: 13, scope: !330)
!365 = !DILocation(line: 104, column: 17, scope: !330)
!366 = !DILocation(line: 104, column: 24, scope: !330)
!367 = !DILocation(line: 104, column: 27, scope: !330)
!368 = !DILocation(line: 104, column: 22, scope: !330)
!369 = !DILocation(line: 104, column: 6, scope: !330)
!370 = !DILocation(line: 104, column: 8, scope: !330)
!371 = !DILocation(line: 105, column: 26, scope: !330)
!372 = !DILocation(line: 105, column: 29, scope: !330)
!373 = !DILocation(line: 105, column: 35, scope: !330)
!374 = !DILocation(line: 105, column: 40, scope: !330)
!375 = !DILocation(line: 105, column: 5, scope: !330)
!376 = !DILocation(line: 107, column: 5, scope: !330)
!377 = !DILocation(line: 108, column: 1, scope: !330)
!378 = distinct !DISubprogram(name: "main", scope: !24, file: !24, line: 61, type: !379, scopeLine: 62, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !2, retainedNodes: !174)
!379 = !DISubroutineType(types: !380)
!380 = !{!221}
!381 = !DILocation(line: 63, column: 5, scope: !378)
!382 = !DILocalVariable(name: "i", scope: !383, file: !24, line: 64, type: !14)
!383 = distinct !DILexicalBlock(scope: !378, file: !24, line: 64, column: 5)
!384 = !DILocation(line: 64, column: 18, scope: !383)
!385 = !DILocation(line: 64, column: 10, scope: !383)
!386 = !DILocation(line: 64, column: 25, scope: !387)
!387 = distinct !DILexicalBlock(scope: !383, file: !24, line: 64, column: 5)
!388 = !DILocation(line: 64, column: 27, scope: !387)
!389 = !DILocation(line: 64, column: 5, scope: !383)
!390 = !DILocation(line: 65, column: 23, scope: !391)
!391 = distinct !DILexicalBlock(scope: !387, file: !24, line: 64, column: 42)
!392 = !DILocation(line: 65, column: 18, scope: !391)
!393 = !DILocation(line: 65, column: 9, scope: !391)
!394 = !DILocation(line: 65, column: 21, scope: !391)
!395 = !DILocation(line: 66, column: 22, scope: !396)
!396 = distinct !DILexicalBlock(scope: !391, file: !24, line: 66, column: 13)
!397 = !DILocation(line: 66, column: 13, scope: !396)
!398 = !DILocation(line: 66, column: 25, scope: !396)
!399 = !DILocation(line: 66, column: 13, scope: !391)
!400 = !DILocation(line: 67, column: 13, scope: !401)
!401 = distinct !DILexicalBlock(scope: !402, file: !24, line: 67, column: 13)
!402 = distinct !DILexicalBlock(scope: !403, file: !24, line: 67, column: 13)
!403 = distinct !DILexicalBlock(scope: !396, file: !24, line: 66, column: 34)
!404 = !DILocation(line: 69, column: 5, scope: !391)
!405 = !DILocation(line: 64, column: 38, scope: !387)
!406 = !DILocation(line: 64, column: 5, scope: !387)
!407 = distinct !{!407, !389, !408, !211}
!408 = !DILocation(line: 69, column: 5, scope: !383)
!409 = !DILocation(line: 70, column: 5, scope: !378)
!410 = !DILocation(line: 71, column: 5, scope: !378)
!411 = distinct !DISubprogram(name: "bounded_spsc_init", scope: !95, file: !95, line: 43, type: !412, scopeLine: 44, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2, retainedNodes: !174)
!412 = !DISubroutineType(types: !413)
!413 = !{null, !276, !99, !28}
!414 = !DILocalVariable(name: "q", arg: 1, scope: !411, file: !95, line: 43, type: !276)
!415 = !DILocation(line: 43, column: 35, scope: !411)
!416 = !DILocalVariable(name: "b", arg: 2, scope: !411, file: !95, line: 43, type: !99)
!417 = !DILocation(line: 43, column: 45, scope: !411)
!418 = !DILocalVariable(name: "s", arg: 3, scope: !411, file: !95, line: 43, type: !28)
!419 = !DILocation(line: 43, column: 58, scope: !411)
!420 = !DILocation(line: 45, column: 5, scope: !421)
!421 = distinct !DILexicalBlock(scope: !422, file: !95, line: 45, column: 5)
!422 = distinct !DILexicalBlock(scope: !411, file: !95, line: 45, column: 5)
!423 = !DILocation(line: 45, column: 5, scope: !422)
!424 = !DILocation(line: 46, column: 5, scope: !425)
!425 = distinct !DILexicalBlock(scope: !426, file: !95, line: 46, column: 5)
!426 = distinct !DILexicalBlock(scope: !411, file: !95, line: 46, column: 5)
!427 = !DILocation(line: 46, column: 5, scope: !426)
!428 = !DILocation(line: 48, column: 15, scope: !411)
!429 = !DILocation(line: 48, column: 5, scope: !411)
!430 = !DILocation(line: 48, column: 8, scope: !411)
!431 = !DILocation(line: 48, column: 13, scope: !411)
!432 = !DILocation(line: 49, column: 15, scope: !411)
!433 = !DILocation(line: 49, column: 5, scope: !411)
!434 = !DILocation(line: 49, column: 8, scope: !411)
!435 = !DILocation(line: 49, column: 13, scope: !411)
!436 = !DILocation(line: 51, column: 21, scope: !411)
!437 = !DILocation(line: 51, column: 24, scope: !411)
!438 = !DILocation(line: 51, column: 5, scope: !411)
!439 = !DILocation(line: 52, column: 21, scope: !411)
!440 = !DILocation(line: 52, column: 24, scope: !411)
!441 = !DILocation(line: 52, column: 5, scope: !411)
!442 = !DILocation(line: 53, column: 1, scope: !411)
!443 = distinct !DISubprogram(name: "launch_threads", scope: !36, file: !36, line: 116, type: !444, scopeLine: 117, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2, retainedNodes: !174)
!444 = !DISubroutineType(types: !445)
!445 = !{null, !14, !48}
!446 = !DILocalVariable(name: "thread_count", arg: 1, scope: !443, file: !36, line: 116, type: !14)
!447 = !DILocation(line: 116, column: 24, scope: !443)
!448 = !DILocalVariable(name: "fun", arg: 2, scope: !443, file: !36, line: 116, type: !48)
!449 = !DILocation(line: 116, column: 51, scope: !443)
!450 = !DILocalVariable(name: "threads", scope: !443, file: !36, line: 118, type: !34)
!451 = !DILocation(line: 118, column: 17, scope: !443)
!452 = !DILocation(line: 118, column: 55, scope: !443)
!453 = !DILocation(line: 118, column: 53, scope: !443)
!454 = !DILocation(line: 118, column: 27, scope: !443)
!455 = !DILocation(line: 120, column: 20, scope: !443)
!456 = !DILocation(line: 120, column: 29, scope: !443)
!457 = !DILocation(line: 120, column: 43, scope: !443)
!458 = !DILocation(line: 120, column: 5, scope: !443)
!459 = !DILocation(line: 122, column: 19, scope: !443)
!460 = !DILocation(line: 122, column: 28, scope: !443)
!461 = !DILocation(line: 122, column: 5, scope: !443)
!462 = !DILocation(line: 124, column: 10, scope: !443)
!463 = !DILocation(line: 124, column: 5, scope: !443)
!464 = !DILocation(line: 125, column: 1, scope: !443)
!465 = distinct !DISubprogram(name: "vatomic32_read_rlx", scope: !466, file: !466, line: 201, type: !467, scopeLine: 202, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2, retainedNodes: !174)
!466 = !DIFile(filename: "libvsync/include/vsync/atomic/internal/builtins.h", directory: "/opt", checksumkind: CSK_MD5, checksum: "e869ed6c255b7830945962ef2e0d4533")
!467 = !DISubroutineType(types: !468)
!468 = !{!28, !469}
!469 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !101, size: 32)
!470 = !DILocalVariable(name: "a", arg: 1, scope: !465, file: !466, line: 201, type: !469)
!471 = !DILocation(line: 201, column: 33, scope: !465)
!472 = !DILocation(line: 203, column: 5, scope: !465)
!473 = !{i64 2148273957}
!474 = !DILocalVariable(name: "tmp", scope: !465, file: !466, line: 204, type: !28)
!475 = !DILocation(line: 204, column: 15, scope: !465)
!476 = !DILocation(line: 205, column: 10, scope: !465)
!477 = !DILocation(line: 205, column: 13, scope: !465)
!478 = !DILocation(line: 204, column: 32, scope: !465)
!479 = !DILocation(line: 206, column: 5, scope: !465)
!480 = !{i64 2148274003}
!481 = !DILocation(line: 207, column: 12, scope: !465)
!482 = !DILocation(line: 207, column: 5, scope: !465)
!483 = distinct !DISubprogram(name: "vatomic32_write_rel", scope: !466, file: !466, line: 446, type: !484, scopeLine: 447, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2, retainedNodes: !174)
!484 = !DISubroutineType(types: !485)
!485 = !{null, !469, !28}
!486 = !DILocalVariable(name: "a", arg: 1, scope: !483, file: !466, line: 446, type: !469)
!487 = !DILocation(line: 446, column: 34, scope: !483)
!488 = !DILocalVariable(name: "v", arg: 2, scope: !483, file: !466, line: 446, type: !28)
!489 = !DILocation(line: 446, column: 47, scope: !483)
!490 = !DILocation(line: 448, column: 5, scope: !483)
!491 = !{i64 2148275385}
!492 = !DILocation(line: 449, column: 23, scope: !483)
!493 = !DILocation(line: 449, column: 26, scope: !483)
!494 = !DILocation(line: 449, column: 30, scope: !483)
!495 = !DILocation(line: 449, column: 5, scope: !483)
!496 = !DILocation(line: 450, column: 5, scope: !483)
!497 = !{i64 2148275431}
!498 = !DILocation(line: 451, column: 1, scope: !483)
!499 = distinct !DISubprogram(name: "vatomic32_read_acq", scope: !466, file: !466, line: 186, type: !467, scopeLine: 187, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2, retainedNodes: !174)
!500 = !DILocalVariable(name: "a", arg: 1, scope: !499, file: !466, line: 186, type: !469)
!501 = !DILocation(line: 186, column: 33, scope: !499)
!502 = !DILocation(line: 188, column: 5, scope: !499)
!503 = !{i64 2148273873}
!504 = !DILocalVariable(name: "tmp", scope: !499, file: !466, line: 189, type: !28)
!505 = !DILocation(line: 189, column: 15, scope: !499)
!506 = !DILocation(line: 190, column: 10, scope: !499)
!507 = !DILocation(line: 190, column: 13, scope: !499)
!508 = !DILocation(line: 189, column: 32, scope: !499)
!509 = !DILocation(line: 191, column: 5, scope: !499)
!510 = !{i64 2148273919}
!511 = !DILocation(line: 192, column: 12, scope: !499)
!512 = !DILocation(line: 192, column: 5, scope: !499)
!513 = distinct !DISubprogram(name: "vatomic32_init", scope: !514, file: !514, line: 4190, type: !484, scopeLine: 4191, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2, retainedNodes: !174)
!514 = !DIFile(filename: "libvsync/include/vsync/atomic/internal/fallback.h", directory: "/opt", checksumkind: CSK_MD5, checksum: "c23435a61c20c52067ad3a797590fbbd")
!515 = !DILocalVariable(name: "a", arg: 1, scope: !513, file: !514, line: 4190, type: !469)
!516 = !DILocation(line: 4190, column: 29, scope: !513)
!517 = !DILocalVariable(name: "v", arg: 2, scope: !513, file: !514, line: 4190, type: !28)
!518 = !DILocation(line: 4190, column: 42, scope: !513)
!519 = !DILocation(line: 4192, column: 21, scope: !513)
!520 = !DILocation(line: 4192, column: 24, scope: !513)
!521 = !DILocation(line: 4192, column: 5, scope: !513)
!522 = !DILocation(line: 4193, column: 1, scope: !513)
!523 = distinct !DISubprogram(name: "vatomic32_write", scope: !466, file: !466, line: 433, type: !484, scopeLine: 434, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2, retainedNodes: !174)
!524 = !DILocalVariable(name: "a", arg: 1, scope: !523, file: !466, line: 433, type: !469)
!525 = !DILocation(line: 433, column: 30, scope: !523)
!526 = !DILocalVariable(name: "v", arg: 2, scope: !523, file: !466, line: 433, type: !28)
!527 = !DILocation(line: 433, column: 43, scope: !523)
!528 = !DILocation(line: 435, column: 5, scope: !523)
!529 = !{i64 2148275301}
!530 = !DILocation(line: 436, column: 23, scope: !523)
!531 = !DILocation(line: 436, column: 26, scope: !523)
!532 = !DILocation(line: 436, column: 30, scope: !523)
!533 = !DILocation(line: 436, column: 5, scope: !523)
!534 = !DILocation(line: 437, column: 5, scope: !523)
!535 = !{i64 2148275347}
!536 = !DILocation(line: 438, column: 1, scope: !523)
!537 = distinct !DISubprogram(name: "create_threads", scope: !36, file: !36, line: 88, type: !538, scopeLine: 90, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2, retainedNodes: !174)
!538 = !DISubroutineType(types: !539)
!539 = !{null, !34, !14, !48, !45}
!540 = !DILocalVariable(name: "threads", arg: 1, scope: !537, file: !36, line: 88, type: !34)
!541 = !DILocation(line: 88, column: 28, scope: !537)
!542 = !DILocalVariable(name: "num_threads", arg: 2, scope: !537, file: !36, line: 88, type: !14)
!543 = !DILocation(line: 88, column: 45, scope: !537)
!544 = !DILocalVariable(name: "fun", arg: 3, scope: !537, file: !36, line: 88, type: !48)
!545 = !DILocation(line: 88, column: 71, scope: !537)
!546 = !DILocalVariable(name: "bind", arg: 4, scope: !537, file: !36, line: 89, type: !45)
!547 = !DILocation(line: 89, column: 24, scope: !537)
!548 = !DILocalVariable(name: "i", scope: !537, file: !36, line: 91, type: !14)
!549 = !DILocation(line: 91, column: 13, scope: !537)
!550 = !DILocation(line: 92, column: 12, scope: !551)
!551 = distinct !DILexicalBlock(scope: !537, file: !36, line: 92, column: 5)
!552 = !DILocation(line: 92, column: 10, scope: !551)
!553 = !DILocation(line: 92, column: 17, scope: !554)
!554 = distinct !DILexicalBlock(scope: !551, file: !36, line: 92, column: 5)
!555 = !DILocation(line: 92, column: 21, scope: !554)
!556 = !DILocation(line: 92, column: 19, scope: !554)
!557 = !DILocation(line: 92, column: 5, scope: !551)
!558 = !DILocation(line: 93, column: 40, scope: !559)
!559 = distinct !DILexicalBlock(scope: !554, file: !36, line: 92, column: 39)
!560 = !DILocation(line: 93, column: 9, scope: !559)
!561 = !DILocation(line: 93, column: 17, scope: !559)
!562 = !DILocation(line: 93, column: 20, scope: !559)
!563 = !DILocation(line: 93, column: 38, scope: !559)
!564 = !DILocation(line: 94, column: 40, scope: !559)
!565 = !DILocation(line: 94, column: 9, scope: !559)
!566 = !DILocation(line: 94, column: 17, scope: !559)
!567 = !DILocation(line: 94, column: 20, scope: !559)
!568 = !DILocation(line: 94, column: 38, scope: !559)
!569 = !DILocation(line: 95, column: 40, scope: !559)
!570 = !DILocation(line: 95, column: 9, scope: !559)
!571 = !DILocation(line: 95, column: 17, scope: !559)
!572 = !DILocation(line: 95, column: 20, scope: !559)
!573 = !DILocation(line: 95, column: 38, scope: !559)
!574 = !DILocation(line: 96, column: 25, scope: !559)
!575 = !DILocation(line: 96, column: 33, scope: !559)
!576 = !DILocation(line: 96, column: 36, scope: !559)
!577 = !DILocation(line: 96, column: 55, scope: !559)
!578 = !DILocation(line: 96, column: 63, scope: !559)
!579 = !DILocation(line: 96, column: 9, scope: !559)
!580 = !DILocation(line: 97, column: 5, scope: !559)
!581 = !DILocation(line: 92, column: 35, scope: !554)
!582 = !DILocation(line: 92, column: 5, scope: !554)
!583 = distinct !{!583, !557, !584, !211}
!584 = !DILocation(line: 97, column: 5, scope: !551)
!585 = !DILocation(line: 99, column: 1, scope: !537)
!586 = distinct !DISubprogram(name: "await_threads", scope: !36, file: !36, line: 102, type: !587, scopeLine: 103, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2, retainedNodes: !174)
!587 = !DISubroutineType(types: !588)
!588 = !{null, !34, !14}
!589 = !DILocalVariable(name: "threads", arg: 1, scope: !586, file: !36, line: 102, type: !34)
!590 = !DILocation(line: 102, column: 27, scope: !586)
!591 = !DILocalVariable(name: "num_threads", arg: 2, scope: !586, file: !36, line: 102, type: !14)
!592 = !DILocation(line: 102, column: 44, scope: !586)
!593 = !DILocalVariable(name: "i", scope: !586, file: !36, line: 104, type: !14)
!594 = !DILocation(line: 104, column: 13, scope: !586)
!595 = !DILocation(line: 105, column: 12, scope: !596)
!596 = distinct !DILexicalBlock(scope: !586, file: !36, line: 105, column: 5)
!597 = !DILocation(line: 105, column: 10, scope: !596)
!598 = !DILocation(line: 105, column: 17, scope: !599)
!599 = distinct !DILexicalBlock(scope: !596, file: !36, line: 105, column: 5)
!600 = !DILocation(line: 105, column: 21, scope: !599)
!601 = !DILocation(line: 105, column: 19, scope: !599)
!602 = !DILocation(line: 105, column: 5, scope: !596)
!603 = !DILocation(line: 106, column: 22, scope: !604)
!604 = distinct !DILexicalBlock(scope: !599, file: !36, line: 105, column: 39)
!605 = !DILocation(line: 106, column: 30, scope: !604)
!606 = !DILocation(line: 106, column: 33, scope: !604)
!607 = !DILocation(line: 106, column: 9, scope: !604)
!608 = !DILocation(line: 107, column: 5, scope: !604)
!609 = !DILocation(line: 105, column: 35, scope: !599)
!610 = !DILocation(line: 105, column: 5, scope: !599)
!611 = distinct !{!611, !602, !612, !211}
!612 = !DILocation(line: 107, column: 5, scope: !596)
!613 = !DILocation(line: 108, column: 1, scope: !586)
!614 = distinct !DISubprogram(name: "common_run", scope: !36, file: !36, line: 48, type: !50, scopeLine: 49, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2, retainedNodes: !174)
!615 = !DILocalVariable(name: "args", arg: 1, scope: !614, file: !36, line: 48, type: !21)
!616 = !DILocation(line: 48, column: 18, scope: !614)
!617 = !DILocalVariable(name: "run_info", scope: !614, file: !36, line: 50, type: !34)
!618 = !DILocation(line: 50, column: 17, scope: !614)
!619 = !DILocation(line: 50, column: 42, scope: !614)
!620 = !DILocation(line: 52, column: 9, scope: !621)
!621 = distinct !DILexicalBlock(scope: !614, file: !36, line: 52, column: 9)
!622 = !DILocation(line: 52, column: 19, scope: !621)
!623 = !DILocation(line: 52, column: 9, scope: !614)
!624 = !DILocation(line: 53, column: 26, scope: !621)
!625 = !DILocation(line: 53, column: 36, scope: !621)
!626 = !DILocation(line: 53, column: 9, scope: !621)
!627 = !DILocation(line: 57, column: 12, scope: !614)
!628 = !DILocation(line: 57, column: 22, scope: !614)
!629 = !DILocation(line: 57, column: 38, scope: !614)
!630 = !DILocation(line: 57, column: 48, scope: !614)
!631 = !DILocation(line: 57, column: 30, scope: !614)
!632 = !DILocation(line: 57, column: 5, scope: !614)
!633 = distinct !DISubprogram(name: "set_cpu_affinity", scope: !36, file: !36, line: 66, type: !634, scopeLine: 67, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2, retainedNodes: !174)
!634 = !DISubroutineType(types: !635)
!635 = !{null, !14}
!636 = !DILocalVariable(name: "target_cpu", arg: 1, scope: !633, file: !36, line: 66, type: !14)
!637 = !DILocation(line: 66, column: 26, scope: !633)
!638 = !DILocation(line: 83, column: 5, scope: !633)
!639 = !DILocation(line: 83, column: 5, scope: !640)
!640 = distinct !DILexicalBlock(scope: !633, file: !36, line: 83, column: 5)
!641 = !DILocation(line: 83, column: 5, scope: !642)
!642 = distinct !DILexicalBlock(scope: !640, file: !36, line: 83, column: 5)
!643 = !DILocation(line: 83, column: 5, scope: !644)
!644 = distinct !DILexicalBlock(scope: !642, file: !36, line: 83, column: 5)
!645 = !DILocation(line: 85, column: 1, scope: !633)
