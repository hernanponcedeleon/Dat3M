; ModuleID = '/opt/libvsync/test/spinlock/cnalock.c'
source_filename = "/opt/libvsync/test/spinlock/cnalock.c"
target datalayout = "e-m:e-p:32:32-Fi8-i64:64-v128:64:128-a:0:32-n32-S64"
target triple = "armv7-unknown-linux-gnueabihf"

%struct.cnalock_s = type { %struct.vatomicptr_s }
%struct.vatomicptr_s = type { ptr }
%struct.cna_node_s = type { %struct.vatomicptr_s, %struct.vatomicptr_s, %struct.vatomic32_s, [116 x i8] }
%struct.vatomic32_s = type { i32 }

@g_cs_x = internal global i32 0, align 4, !dbg !0
@g_cs_y = internal global i32 0, align 4, !dbg !67
@.str = private unnamed_addr constant [17 x i8] c"g_cs_x == g_cs_y\00", align 1, !dbg !34
@.str.1 = private unnamed_addr constant [51 x i8] c"/opt/libvsync/test/include/test/boilerplate/lock.h\00", align 1, !dbg !41
@__PRETTY_FUNCTION__.check = private unnamed_addr constant [17 x i8] c"void check(void)\00", align 1, !dbg !46
@.str.2 = private unnamed_addr constant [22 x i8] c"g_cs_x == (5 + 0 + 0)\00", align 1, !dbg !50
@lock = dso_local global %struct.cnalock_s zeroinitializer, align 4, !dbg !55
@nodes = dso_local global [5 x %struct.cna_node_s] zeroinitializer, align 128, !dbg !62
@_cnalock_keep_lock_local.cnt = internal global i32 0, align 4, !dbg !69

; Function Attrs: noinline nounwind optnone
define dso_local void @init() #0 !dbg !82 {
  ret void, !dbg !85
}

; Function Attrs: noinline nounwind optnone
define dso_local void @fini() #0 !dbg !86 {
  ret void, !dbg !87
}

; Function Attrs: noinline nounwind optnone
define dso_local void @cs() #0 !dbg !88 {
  %1 = load i32, ptr @g_cs_x, align 4, !dbg !89
  %2 = add i32 %1, 1, !dbg !89
  store i32 %2, ptr @g_cs_x, align 4, !dbg !89
  %3 = load i32, ptr @g_cs_y, align 4, !dbg !90
  %4 = add i32 %3, 1, !dbg !90
  store i32 %4, ptr @g_cs_y, align 4, !dbg !90
  ret void, !dbg !91
}

; Function Attrs: noinline nounwind optnone
define dso_local void @check() #0 !dbg !92 {
  %1 = load i32, ptr @g_cs_x, align 4, !dbg !93
  %2 = load i32, ptr @g_cs_y, align 4, !dbg !93
  %3 = icmp eq i32 %1, %2, !dbg !93
  br i1 %3, label %4, label %5, !dbg !96

4:                                                ; preds = %0
  br label %6, !dbg !96

5:                                                ; preds = %0
  call void @__assert_fail(ptr noundef @.str, ptr noundef @.str.1, i32 noundef 117, ptr noundef @__PRETTY_FUNCTION__.check) #4, !dbg !93
  unreachable, !dbg !93

6:                                                ; preds = %4
  %7 = load i32, ptr @g_cs_x, align 4, !dbg !97
  %8 = icmp eq i32 %7, 5, !dbg !97
  br i1 %8, label %9, label %10, !dbg !100

9:                                                ; preds = %6
  br label %11, !dbg !100

10:                                               ; preds = %6
  call void @__assert_fail(ptr noundef @.str.2, ptr noundef @.str.1, i32 noundef 118, ptr noundef @__PRETTY_FUNCTION__.check) #4, !dbg !97
  unreachable, !dbg !97

11:                                               ; preds = %9
  ret void, !dbg !101
}

; Function Attrs: cold noreturn nounwind
declare void @__assert_fail(ptr noundef, ptr noundef, i32 noundef, ptr noundef) #1

; Function Attrs: noinline nounwind optnone
define dso_local i32 @main() #0 !dbg !102 {
  %1 = alloca i32, align 4
  %2 = alloca [5 x i32], align 4
  %3 = alloca i32, align 4
  %4 = alloca i32, align 4
  store i32 0, ptr %1, align 4
    #dbg_declare(ptr %2, !107, !DIExpression(), !112)
  call void @init(), !dbg !113
    #dbg_declare(ptr %3, !114, !DIExpression(), !116)
  store i32 0, ptr %3, align 4, !dbg !116
  br label %5, !dbg !117

5:                                                ; preds = %14, %0
  %6 = load i32, ptr %3, align 4, !dbg !118
  %7 = icmp ult i32 %6, 5, !dbg !120
  br i1 %7, label %8, label %17, !dbg !121

8:                                                ; preds = %5
  %9 = load i32, ptr %3, align 4, !dbg !122
  %10 = getelementptr inbounds [5 x i32], ptr %2, i32 0, i32 %9, !dbg !124
  %11 = load i32, ptr %3, align 4, !dbg !125
  %12 = inttoptr i32 %11 to ptr, !dbg !126
  %13 = call i32 @pthread_create(ptr noundef %10, ptr noundef null, ptr noundef @run, ptr noundef %12) #5, !dbg !127
  br label %14, !dbg !128

14:                                               ; preds = %8
  %15 = load i32, ptr %3, align 4, !dbg !129
  %16 = add i32 %15, 1, !dbg !129
  store i32 %16, ptr %3, align 4, !dbg !129
  br label %5, !dbg !130, !llvm.loop !131

17:                                               ; preds = %5
  call void @post(), !dbg !134
    #dbg_declare(ptr %4, !135, !DIExpression(), !137)
  store i32 0, ptr %4, align 4, !dbg !137
  br label %18, !dbg !138

18:                                               ; preds = %26, %17
  %19 = load i32, ptr %4, align 4, !dbg !139
  %20 = icmp ult i32 %19, 5, !dbg !141
  br i1 %20, label %21, label %29, !dbg !142

21:                                               ; preds = %18
  %22 = load i32, ptr %4, align 4, !dbg !143
  %23 = getelementptr inbounds [5 x i32], ptr %2, i32 0, i32 %22, !dbg !145
  %24 = load i32, ptr %23, align 4, !dbg !145
  %25 = call i32 @pthread_join(i32 noundef %24, ptr noundef null), !dbg !146
  br label %26, !dbg !147

26:                                               ; preds = %21
  %27 = load i32, ptr %4, align 4, !dbg !148
  %28 = add i32 %27, 1, !dbg !148
  store i32 %28, ptr %4, align 4, !dbg !148
  br label %18, !dbg !149, !llvm.loop !150

29:                                               ; preds = %18
  call void @check(), !dbg !152
  call void @fini(), !dbg !153
  ret i32 0, !dbg !154
}

; Function Attrs: nounwind
declare i32 @pthread_create(ptr noundef, ptr noundef, ptr noundef, ptr noundef) #2

; Function Attrs: noinline nounwind optnone
define internal ptr @run(ptr noundef %0) #0 !dbg !155 {
  %2 = alloca ptr, align 4
  %3 = alloca i32, align 4
  %4 = alloca i32, align 4
  %5 = alloca i32, align 4
  %6 = alloca i32, align 4
  store ptr %0, ptr %2, align 4
    #dbg_declare(ptr %2, !158, !DIExpression(), !159)
    #dbg_declare(ptr %3, !160, !DIExpression(), !161)
  %7 = load ptr, ptr %2, align 4, !dbg !162
  %8 = ptrtoint ptr %7 to i32, !dbg !163
  store i32 %8, ptr %3, align 4, !dbg !161
    #dbg_declare(ptr %4, !164, !DIExpression(), !166)
  store i32 0, ptr %4, align 4, !dbg !166
  br label %9, !dbg !167

9:                                                ; preds = %64, %1
  %10 = load i32, ptr %4, align 4, !dbg !168
  %11 = icmp eq i32 %10, 0, !dbg !170
  br i1 %11, label %21, label %12, !dbg !171

12:                                               ; preds = %9
  %13 = load i32, ptr %4, align 4, !dbg !172
  %14 = icmp eq i32 %13, 1, !dbg !172
  br i1 %14, label %15, label %19, !dbg !172

15:                                               ; preds = %12
  %16 = load i32, ptr %3, align 4, !dbg !172
  %17 = add i32 %16, 1, !dbg !172
  %18 = icmp ult i32 %17, 1, !dbg !172
  br label %19

19:                                               ; preds = %15, %12
  %20 = phi i1 [ false, %12 ], [ %18, %15 ], !dbg !173
  br label %21, !dbg !171

21:                                               ; preds = %19, %9
  %22 = phi i1 [ true, %9 ], [ %20, %19 ]
  br i1 %22, label %23, label %67, !dbg !174

23:                                               ; preds = %21
    #dbg_declare(ptr %5, !175, !DIExpression(), !178)
  store i32 0, ptr %5, align 4, !dbg !178
  br label %24, !dbg !179

24:                                               ; preds = %40, %23
  %25 = load i32, ptr %5, align 4, !dbg !180
  %26 = icmp eq i32 %25, 0, !dbg !182
  br i1 %26, label %36, label %27, !dbg !183

27:                                               ; preds = %24
  %28 = load i32, ptr %5, align 4, !dbg !184
  %29 = icmp eq i32 %28, 1, !dbg !184
  br i1 %29, label %30, label %34, !dbg !184

30:                                               ; preds = %27
  %31 = load i32, ptr %3, align 4, !dbg !184
  %32 = add i32 %31, 1, !dbg !184
  %33 = icmp ult i32 %32, 1, !dbg !184
  br label %34

34:                                               ; preds = %30, %27
  %35 = phi i1 [ false, %27 ], [ %33, %30 ], !dbg !185
  br label %36, !dbg !183

36:                                               ; preds = %34, %24
  %37 = phi i1 [ true, %24 ], [ %35, %34 ]
  br i1 %37, label %38, label %43, !dbg !186

38:                                               ; preds = %36
  %39 = load i32, ptr %3, align 4, !dbg !187
  call void @acquire(i32 noundef %39), !dbg !189
  call void @cs(), !dbg !190
  br label %40, !dbg !191

40:                                               ; preds = %38
  %41 = load i32, ptr %5, align 4, !dbg !192
  %42 = add nsw i32 %41, 1, !dbg !192
  store i32 %42, ptr %5, align 4, !dbg !192
  br label %24, !dbg !193, !llvm.loop !194

43:                                               ; preds = %36
    #dbg_declare(ptr %6, !196, !DIExpression(), !198)
  store i32 0, ptr %6, align 4, !dbg !198
  br label %44, !dbg !199

44:                                               ; preds = %60, %43
  %45 = load i32, ptr %6, align 4, !dbg !200
  %46 = icmp eq i32 %45, 0, !dbg !202
  br i1 %46, label %56, label %47, !dbg !203

47:                                               ; preds = %44
  %48 = load i32, ptr %6, align 4, !dbg !204
  %49 = icmp eq i32 %48, 1, !dbg !204
  br i1 %49, label %50, label %54, !dbg !204

50:                                               ; preds = %47
  %51 = load i32, ptr %3, align 4, !dbg !204
  %52 = add i32 %51, 1, !dbg !204
  %53 = icmp ult i32 %52, 1, !dbg !204
  br label %54

54:                                               ; preds = %50, %47
  %55 = phi i1 [ false, %47 ], [ %53, %50 ], !dbg !205
  br label %56, !dbg !203

56:                                               ; preds = %54, %44
  %57 = phi i1 [ true, %44 ], [ %55, %54 ]
  br i1 %57, label %58, label %63, !dbg !206

58:                                               ; preds = %56
  %59 = load i32, ptr %3, align 4, !dbg !207
  call void @release(i32 noundef %59), !dbg !209
  br label %60, !dbg !210

60:                                               ; preds = %58
  %61 = load i32, ptr %6, align 4, !dbg !211
  %62 = add nsw i32 %61, 1, !dbg !211
  store i32 %62, ptr %6, align 4, !dbg !211
  br label %44, !dbg !212, !llvm.loop !213

63:                                               ; preds = %56
  br label %64, !dbg !215

64:                                               ; preds = %63
  %65 = load i32, ptr %4, align 4, !dbg !216
  %66 = add nsw i32 %65, 1, !dbg !216
  store i32 %66, ptr %4, align 4, !dbg !216
  br label %9, !dbg !217, !llvm.loop !218

67:                                               ; preds = %21
  ret ptr null, !dbg !220
}

; Function Attrs: noinline nounwind optnone
define dso_local void @post() #0 !dbg !221 {
  ret void, !dbg !222
}

declare i32 @pthread_join(i32 noundef, ptr noundef) #3

; Function Attrs: noinline nounwind optnone
define dso_local void @acquire(i32 noundef %0) #0 !dbg !223 {
  %2 = alloca i32, align 4
  store i32 %0, ptr %2, align 4
    #dbg_declare(ptr %2, !226, !DIExpression(), !227)
  %3 = load i32, ptr %2, align 4, !dbg !228
  %4 = getelementptr inbounds [5 x %struct.cna_node_s], ptr @nodes, i32 0, i32 %3, !dbg !229
  %5 = load i32, ptr %2, align 4, !dbg !230
  %6 = icmp ult i32 %5, 2, !dbg !230
  %7 = zext i1 %6 to i32, !dbg !230
  call void @cnalock_acquire(ptr noundef @lock, ptr noundef %4, i32 noundef %7), !dbg !231
  ret void, !dbg !232
}

; Function Attrs: noinline nounwind optnone
define internal void @cnalock_acquire(ptr noundef %0, ptr noundef %1, i32 noundef %2) #0 !dbg !233 {
  %4 = alloca ptr, align 4
  %5 = alloca ptr, align 4
  %6 = alloca i32, align 4
  %7 = alloca ptr, align 4
  store ptr %0, ptr %4, align 4
    #dbg_declare(ptr %4, !237, !DIExpression(), !238)
  store ptr %1, ptr %5, align 4
    #dbg_declare(ptr %5, !239, !DIExpression(), !240)
  store i32 %2, ptr %6, align 4
    #dbg_declare(ptr %6, !241, !DIExpression(), !242)
  %8 = load ptr, ptr %5, align 4, !dbg !243
  %9 = getelementptr inbounds %struct.cna_node_s, ptr %8, i32 0, i32 0, !dbg !244
  call void @vatomicptr_write_rlx(ptr noundef %9, ptr noundef null), !dbg !245
  %10 = load ptr, ptr %5, align 4, !dbg !246
  %11 = getelementptr inbounds %struct.cna_node_s, ptr %10, i32 0, i32 1, !dbg !247
  call void @vatomicptr_write_rlx(ptr noundef %11, ptr noundef null), !dbg !248
  %12 = load ptr, ptr %5, align 4, !dbg !249
  %13 = getelementptr inbounds %struct.cna_node_s, ptr %12, i32 0, i32 2, !dbg !250
  call void @vatomic32_write_rlx(ptr noundef %13, i32 noundef -1), !dbg !251
    #dbg_declare(ptr %7, !252, !DIExpression(), !253)
  %14 = load ptr, ptr %4, align 4, !dbg !254
  %15 = getelementptr inbounds %struct.cnalock_s, ptr %14, i32 0, i32 0, !dbg !255
  %16 = load ptr, ptr %5, align 4, !dbg !256
  %17 = call ptr @vatomicptr_xchg(ptr noundef %15, ptr noundef %16), !dbg !257
  store ptr %17, ptr %7, align 4, !dbg !253
  %18 = load ptr, ptr %7, align 4, !dbg !258
  %19 = icmp ne ptr %18, null, !dbg !258
  br i1 %19, label %23, label %20, !dbg !260

20:                                               ; preds = %3
  %21 = load ptr, ptr %5, align 4, !dbg !261
  %22 = getelementptr inbounds %struct.cna_node_s, ptr %21, i32 0, i32 0, !dbg !263
  call void @vatomicptr_write_rlx(ptr noundef %22, ptr noundef inttoptr (i32 1 to ptr)), !dbg !264
  br label %33, !dbg !265

23:                                               ; preds = %3
  %24 = load ptr, ptr %5, align 4, !dbg !266
  %25 = getelementptr inbounds %struct.cna_node_s, ptr %24, i32 0, i32 2, !dbg !267
  %26 = load i32, ptr %6, align 4, !dbg !268
  call void @vatomic32_write_rlx(ptr noundef %25, i32 noundef %26), !dbg !269
  %27 = load ptr, ptr %7, align 4, !dbg !270
  %28 = getelementptr inbounds %struct.cna_node_s, ptr %27, i32 0, i32 1, !dbg !271
  %29 = load ptr, ptr %5, align 4, !dbg !272
  call void @vatomicptr_write_rel(ptr noundef %28, ptr noundef %29), !dbg !273
  %30 = load ptr, ptr %5, align 4, !dbg !274
  %31 = getelementptr inbounds %struct.cna_node_s, ptr %30, i32 0, i32 0, !dbg !275
  %32 = call ptr @vatomicptr_await_neq_acq(ptr noundef %31, ptr noundef null), !dbg !276
  br label %33, !dbg !277

33:                                               ; preds = %23, %20
  ret void, !dbg !277
}

; Function Attrs: noinline nounwind optnone
define dso_local void @release(i32 noundef %0) #0 !dbg !278 {
  %2 = alloca i32, align 4
  store i32 %0, ptr %2, align 4
    #dbg_declare(ptr %2, !279, !DIExpression(), !280)
  %3 = load i32, ptr %2, align 4, !dbg !281
  %4 = getelementptr inbounds [5 x %struct.cna_node_s], ptr @nodes, i32 0, i32 %3, !dbg !282
  %5 = load i32, ptr %2, align 4, !dbg !283
  %6 = icmp ult i32 %5, 2, !dbg !283
  %7 = zext i1 %6 to i32, !dbg !283
  call void @cnalock_release(ptr noundef @lock, ptr noundef %4, i32 noundef %7), !dbg !284
  ret void, !dbg !285
}

; Function Attrs: noinline nounwind optnone
define internal void @cnalock_release(ptr noundef %0, ptr noundef %1, i32 noundef %2) #0 !dbg !286 {
  %4 = alloca ptr, align 4
  %5 = alloca ptr, align 4
  %6 = alloca i32, align 4
  %7 = alloca ptr, align 4
  %8 = alloca ptr, align 4
  %9 = alloca ptr, align 4
  %10 = alloca ptr, align 4
  %11 = alloca ptr, align 4
  %12 = alloca ptr, align 4
  %13 = alloca i32, align 4
  store ptr %0, ptr %4, align 4
    #dbg_declare(ptr %4, !287, !DIExpression(), !288)
  store ptr %1, ptr %5, align 4
    #dbg_declare(ptr %5, !289, !DIExpression(), !290)
  store i32 %2, ptr %6, align 4
    #dbg_declare(ptr %6, !291, !DIExpression(), !292)
    #dbg_declare(ptr %7, !293, !DIExpression(), !294)
  %14 = load ptr, ptr %5, align 4, !dbg !295
  %15 = getelementptr inbounds %struct.cna_node_s, ptr %14, i32 0, i32 1, !dbg !296
  %16 = call ptr @vatomicptr_read_acq(ptr noundef %15), !dbg !297
  store ptr %16, ptr %7, align 4, !dbg !294
    #dbg_declare(ptr %8, !298, !DIExpression(), !299)
  %17 = load ptr, ptr %5, align 4, !dbg !300
  %18 = getelementptr inbounds %struct.cna_node_s, ptr %17, i32 0, i32 0, !dbg !301
  %19 = call ptr @vatomicptr_read_rlx(ptr noundef %18), !dbg !302
  store ptr %19, ptr %8, align 4, !dbg !299
  %20 = load ptr, ptr %7, align 4, !dbg !303
  %21 = icmp ne ptr %20, null, !dbg !303
  br i1 %21, label %57, label %22, !dbg !305

22:                                               ; preds = %3
  %23 = load ptr, ptr %8, align 4, !dbg !306
  %24 = icmp eq ptr %23, inttoptr (i32 1 to ptr), !dbg !309
  br i1 %24, label %25, label %34, !dbg !310

25:                                               ; preds = %22
  %26 = load ptr, ptr %4, align 4, !dbg !311
  %27 = getelementptr inbounds %struct.cnalock_s, ptr %26, i32 0, i32 0, !dbg !314
  %28 = load ptr, ptr %5, align 4, !dbg !315
  %29 = call ptr @vatomicptr_cmpxchg_rel(ptr noundef %27, ptr noundef %28, ptr noundef null), !dbg !316
  %30 = load ptr, ptr %5, align 4, !dbg !317
  %31 = icmp eq ptr %29, %30, !dbg !318
  br i1 %31, label %32, label %33, !dbg !319

32:                                               ; preds = %25
  br label %91, !dbg !320

33:                                               ; preds = %25
  br label %53, !dbg !322

34:                                               ; preds = %22
    #dbg_declare(ptr %9, !323, !DIExpression(), !325)
  %35 = load ptr, ptr %8, align 4, !dbg !326
  store ptr %35, ptr %9, align 4, !dbg !325
    #dbg_declare(ptr %10, !327, !DIExpression(), !328)
  %36 = load ptr, ptr %9, align 4, !dbg !329
  %37 = getelementptr inbounds %struct.cna_node_s, ptr %36, i32 0, i32 1, !dbg !330
  %38 = call ptr @vatomicptr_xchg_rlx(ptr noundef %37, ptr noundef null), !dbg !331
  store ptr %38, ptr %10, align 4, !dbg !328
  %39 = load ptr, ptr %4, align 4, !dbg !332
  %40 = getelementptr inbounds %struct.cnalock_s, ptr %39, i32 0, i32 0, !dbg !334
  %41 = load ptr, ptr %5, align 4, !dbg !335
  %42 = load ptr, ptr %9, align 4, !dbg !336
  %43 = call ptr @vatomicptr_cmpxchg_rel(ptr noundef %40, ptr noundef %41, ptr noundef %42), !dbg !337
  %44 = load ptr, ptr %5, align 4, !dbg !338
  %45 = icmp eq ptr %43, %44, !dbg !339
  br i1 %45, label %46, label %49, !dbg !340

46:                                               ; preds = %34
  %47 = load ptr, ptr %10, align 4, !dbg !341
  %48 = getelementptr inbounds %struct.cna_node_s, ptr %47, i32 0, i32 0, !dbg !343
  call void @vatomicptr_write_rel(ptr noundef %48, ptr noundef inttoptr (i32 1 to ptr)), !dbg !344
  br label %91, !dbg !345

49:                                               ; preds = %34
  %50 = load ptr, ptr %9, align 4, !dbg !346
  %51 = getelementptr inbounds %struct.cna_node_s, ptr %50, i32 0, i32 1, !dbg !347
  %52 = load ptr, ptr %10, align 4, !dbg !348
  call void @vatomicptr_write_rlx(ptr noundef %51, ptr noundef %52), !dbg !349
  br label %53

53:                                               ; preds = %49, %33
  %54 = load ptr, ptr %5, align 4, !dbg !350
  %55 = getelementptr inbounds %struct.cna_node_s, ptr %54, i32 0, i32 1, !dbg !351
  %56 = call ptr @vatomicptr_await_neq_acq(ptr noundef %55, ptr noundef null), !dbg !352
  store ptr %56, ptr %7, align 4, !dbg !353
  br label %57, !dbg !354

57:                                               ; preds = %53, %3
    #dbg_declare(ptr %11, !355, !DIExpression(), !356)
  store ptr null, ptr %11, align 4, !dbg !356
    #dbg_declare(ptr %12, !357, !DIExpression(), !358)
  store ptr inttoptr (i32 1 to ptr), ptr %12, align 4, !dbg !358
    #dbg_declare(ptr %13, !359, !DIExpression(), !360)
  %58 = call i32 @_cnalock_keep_lock_local(), !dbg !361
  store i32 %58, ptr %13, align 4, !dbg !360
  %59 = load i32, ptr %13, align 4, !dbg !362
  %60 = icmp ne i32 %59, 0, !dbg !362
  br i1 %60, label %61, label %68, !dbg !364

61:                                               ; preds = %57
  %62 = load ptr, ptr %5, align 4, !dbg !365
  %63 = load i32, ptr %6, align 4, !dbg !367
  %64 = call ptr @_cnalock_find_successor(ptr noundef %62, i32 noundef %63), !dbg !368
  store ptr %64, ptr %11, align 4, !dbg !369
  %65 = load ptr, ptr %5, align 4, !dbg !370
  %66 = getelementptr inbounds %struct.cna_node_s, ptr %65, i32 0, i32 0, !dbg !371
  %67 = call ptr @vatomicptr_read_rlx(ptr noundef %66), !dbg !372
  store ptr %67, ptr %8, align 4, !dbg !373
  br label %68, !dbg !374

68:                                               ; preds = %61, %57
  %69 = load i32, ptr %13, align 4, !dbg !375
  %70 = icmp ne i32 %69, 0, !dbg !375
  br i1 %70, label %71, label %76, !dbg !377

71:                                               ; preds = %68
  %72 = load ptr, ptr %11, align 4, !dbg !378
  %73 = icmp ne ptr %72, null, !dbg !378
  br i1 %73, label %74, label %76, !dbg !379

74:                                               ; preds = %71
  %75 = load ptr, ptr %8, align 4, !dbg !380
  store ptr %75, ptr %12, align 4, !dbg !382
  br label %87, !dbg !383

76:                                               ; preds = %71, %68
  %77 = load ptr, ptr %8, align 4, !dbg !384
  %78 = icmp ugt ptr %77, inttoptr (i32 1 to ptr), !dbg !386
  br i1 %78, label %79, label %84, !dbg !387

79:                                               ; preds = %76
  %80 = load ptr, ptr %8, align 4, !dbg !388
  %81 = getelementptr inbounds %struct.cna_node_s, ptr %80, i32 0, i32 1, !dbg !390
  %82 = load ptr, ptr %7, align 4, !dbg !391
  %83 = call ptr @vatomicptr_xchg_rlx(ptr noundef %81, ptr noundef %82), !dbg !392
  store ptr %83, ptr %11, align 4, !dbg !393
  br label %86, !dbg !394

84:                                               ; preds = %76
  %85 = load ptr, ptr %7, align 4, !dbg !395
  store ptr %85, ptr %11, align 4, !dbg !397
  br label %86

86:                                               ; preds = %84, %79
  br label %87

87:                                               ; preds = %86, %74
  %88 = load ptr, ptr %11, align 4, !dbg !398
  %89 = getelementptr inbounds %struct.cna_node_s, ptr %88, i32 0, i32 0, !dbg !399
  %90 = load ptr, ptr %12, align 4, !dbg !400
  call void @vatomicptr_write_rel(ptr noundef %89, ptr noundef %90), !dbg !401
  br label %91, !dbg !402

91:                                               ; preds = %87, %46, %32
  ret void, !dbg !402
}

; Function Attrs: noinline nounwind optnone
define internal void @vatomicptr_write_rlx(ptr noundef %0, ptr noundef %1) #0 !dbg !403 {
  %3 = alloca ptr, align 4
  %4 = alloca ptr, align 4
  store ptr %0, ptr %3, align 4
    #dbg_declare(ptr %3, !408, !DIExpression(), !409)
  store ptr %1, ptr %4, align 4
    #dbg_declare(ptr %4, !410, !DIExpression(), !411)
  %5 = load ptr, ptr %4, align 4, !dbg !412
  %6 = load ptr, ptr %3, align 4, !dbg !413
  %7 = getelementptr inbounds %struct.vatomicptr_s, ptr %6, i32 0, i32 0, !dbg !414
  call void asm sideeffect " \0Astr $0, $1\0A \0A", "r,*Q,~{memory}"(ptr %5, ptr elementtype(ptr) %7) #5, !dbg !415, !srcloc !416
  ret void, !dbg !417
}

; Function Attrs: noinline nounwind optnone
define internal void @vatomic32_write_rlx(ptr noundef %0, i32 noundef %1) #0 !dbg !418 {
  %3 = alloca ptr, align 4
  %4 = alloca i32, align 4
  store ptr %0, ptr %3, align 4
    #dbg_declare(ptr %3, !422, !DIExpression(), !423)
  store i32 %1, ptr %4, align 4
    #dbg_declare(ptr %4, !424, !DIExpression(), !425)
  %5 = load i32, ptr %4, align 4, !dbg !426
  %6 = load ptr, ptr %3, align 4, !dbg !427
  %7 = getelementptr inbounds %struct.vatomic32_s, ptr %6, i32 0, i32 0, !dbg !428
  call void asm sideeffect " \0Astr $0, $1\0A \0A", "r,*Q,~{memory}"(i32 %5, ptr elementtype(i32) %7) #5, !dbg !429, !srcloc !430
  ret void, !dbg !431
}

; Function Attrs: noinline nounwind optnone
define internal ptr @vatomicptr_xchg(ptr noundef %0, ptr noundef %1) #0 !dbg !432 {
  %3 = alloca ptr, align 4
  %4 = alloca ptr, align 4
  %5 = alloca ptr, align 4
  %6 = alloca i32, align 4
  store ptr %0, ptr %3, align 4
    #dbg_declare(ptr %3, !435, !DIExpression(), !436)
  store ptr %1, ptr %4, align 4
    #dbg_declare(ptr %4, !437, !DIExpression(), !438)
    #dbg_declare(ptr %5, !439, !DIExpression(), !440)
    #dbg_declare(ptr %6, !441, !DIExpression(), !442)
  %7 = load ptr, ptr %4, align 4, !dbg !443
  %8 = load ptr, ptr %3, align 4, !dbg !444
  %9 = getelementptr inbounds %struct.vatomicptr_s, ptr %8, i32 0, i32 0, !dbg !445
  %10 = call { ptr, i32 } asm sideeffect "dmb ish \0A1:\0Aldrex $0, $3\0Astrex $1, $2, $3\0Acmp $1, #0 \0Abne 1b\0Admb ish \0A", "=&r,=&r,r,*Q,~{memory},~{cc}"(ptr %7, ptr elementtype(ptr) %9) #5, !dbg !446, !srcloc !447
  %11 = extractvalue { ptr, i32 } %10, 0, !dbg !446
  %12 = extractvalue { ptr, i32 } %10, 1, !dbg !446
  store ptr %11, ptr %5, align 4, !dbg !446
  store i32 %12, ptr %6, align 4, !dbg !446
  %13 = load ptr, ptr %5, align 4, !dbg !448
  ret ptr %13, !dbg !449
}

; Function Attrs: noinline nounwind optnone
define internal void @vatomicptr_write_rel(ptr noundef %0, ptr noundef %1) #0 !dbg !450 {
  %3 = alloca ptr, align 4
  %4 = alloca ptr, align 4
  store ptr %0, ptr %3, align 4
    #dbg_declare(ptr %3, !451, !DIExpression(), !452)
  store ptr %1, ptr %4, align 4
    #dbg_declare(ptr %4, !453, !DIExpression(), !454)
  %5 = load ptr, ptr %4, align 4, !dbg !455
  %6 = load ptr, ptr %3, align 4, !dbg !456
  %7 = getelementptr inbounds %struct.vatomicptr_s, ptr %6, i32 0, i32 0, !dbg !457
  call void asm sideeffect "dmb ish \0Astr $0, $1\0A \0A", "r,*Q,~{memory}"(ptr %5, ptr elementtype(ptr) %7) #5, !dbg !458, !srcloc !459
  ret void, !dbg !460
}

; Function Attrs: noinline nounwind optnone
define internal ptr @vatomicptr_await_neq_acq(ptr noundef %0, ptr noundef %1) #0 !dbg !461 {
  %3 = alloca ptr, align 4
  %4 = alloca ptr, align 4
  %5 = alloca ptr, align 4
  store ptr %0, ptr %3, align 4
    #dbg_declare(ptr %3, !467, !DIExpression(), !468)
  store ptr %1, ptr %4, align 4
    #dbg_declare(ptr %4, !469, !DIExpression(), !470)
    #dbg_declare(ptr %5, !471, !DIExpression(), !472)
  store ptr null, ptr %5, align 4, !dbg !472
  br label %6, !dbg !473

6:                                                ; preds = %12, %2
  %7 = load ptr, ptr %3, align 4, !dbg !473
  %8 = call ptr @vatomicptr_read_acq(ptr noundef %7), !dbg !473
  store ptr %8, ptr %5, align 4, !dbg !473
  %9 = load ptr, ptr %5, align 4, !dbg !473
  %10 = load ptr, ptr %4, align 4, !dbg !473
  %11 = icmp eq ptr %9, %10, !dbg !473
  br i1 %11, label %12, label %13, !dbg !473

12:                                               ; preds = %6
  call void asm sideeffect "yield", "~{memory}"() #5, !dbg !474, !srcloc !476
  br label %6, !dbg !473, !llvm.loop !477

13:                                               ; preds = %6
  %14 = load ptr, ptr %5, align 4, !dbg !479
  ret ptr %14, !dbg !480
}

; Function Attrs: noinline nounwind optnone
define internal ptr @vatomicptr_read_acq(ptr noundef %0) #0 !dbg !481 {
  %2 = alloca ptr, align 4
  %3 = alloca ptr, align 4
  store ptr %0, ptr %2, align 4
    #dbg_declare(ptr %2, !484, !DIExpression(), !485)
    #dbg_declare(ptr %3, !486, !DIExpression(), !487)
  %4 = load ptr, ptr %2, align 4, !dbg !488
  %5 = getelementptr inbounds %struct.vatomicptr_s, ptr %4, i32 0, i32 0, !dbg !489
  %6 = call ptr asm sideeffect "ldr $0, $1 \0Admb ish\0A", "=&r,*Q,~{memory}"(ptr elementtype(ptr) %5) #5, !dbg !490, !srcloc !491
  store ptr %6, ptr %3, align 4, !dbg !490
  %7 = load ptr, ptr %3, align 4, !dbg !492
  ret ptr %7, !dbg !493
}

; Function Attrs: noinline nounwind optnone
define internal ptr @vatomicptr_read_rlx(ptr noundef %0) #0 !dbg !494 {
  %2 = alloca ptr, align 4
  %3 = alloca ptr, align 4
  store ptr %0, ptr %2, align 4
    #dbg_declare(ptr %2, !495, !DIExpression(), !496)
    #dbg_declare(ptr %3, !497, !DIExpression(), !498)
  %4 = load ptr, ptr %2, align 4, !dbg !499
  %5 = getelementptr inbounds %struct.vatomicptr_s, ptr %4, i32 0, i32 0, !dbg !500
  %6 = call ptr asm sideeffect "ldr $0, $1 \0A\0A", "=&r,*Q,~{memory}"(ptr elementtype(ptr) %5) #5, !dbg !501, !srcloc !502
  store ptr %6, ptr %3, align 4, !dbg !501
  %7 = load ptr, ptr %3, align 4, !dbg !503
  ret ptr %7, !dbg !504
}

; Function Attrs: noinline nounwind optnone
define internal ptr @vatomicptr_cmpxchg_rel(ptr noundef %0, ptr noundef %1, ptr noundef %2) #0 !dbg !505 {
  %4 = alloca ptr, align 4
  %5 = alloca ptr, align 4
  %6 = alloca ptr, align 4
  %7 = alloca ptr, align 4
  %8 = alloca i32, align 4
  store ptr %0, ptr %4, align 4
    #dbg_declare(ptr %4, !508, !DIExpression(), !509)
  store ptr %1, ptr %5, align 4
    #dbg_declare(ptr %5, !510, !DIExpression(), !511)
  store ptr %2, ptr %6, align 4
    #dbg_declare(ptr %6, !512, !DIExpression(), !513)
    #dbg_declare(ptr %7, !514, !DIExpression(), !515)
    #dbg_declare(ptr %8, !516, !DIExpression(), !517)
  %9 = load ptr, ptr %6, align 4, !dbg !518
  %10 = load ptr, ptr %5, align 4, !dbg !519
  %11 = load ptr, ptr %4, align 4, !dbg !520
  %12 = getelementptr inbounds %struct.vatomicptr_s, ptr %11, i32 0, i32 0, !dbg !521
  %13 = call { ptr, i32 } asm sideeffect "dmb ish \0A1:\0Aldrex $0, $4\0Acmp $0, $3\0Abne 2f\0Astrex $1, $2, $4\0Acmp $1, #0 \0Abne 1b\0A2:\0A \0A", "=&r,=&r,r,r,*Q,~{memory},~{cc}"(ptr %9, ptr %10, ptr elementtype(ptr) %12) #5, !dbg !522, !srcloc !523
  %14 = extractvalue { ptr, i32 } %13, 0, !dbg !522
  %15 = extractvalue { ptr, i32 } %13, 1, !dbg !522
  store ptr %14, ptr %7, align 4, !dbg !522
  store i32 %15, ptr %8, align 4, !dbg !522
  %16 = load ptr, ptr %7, align 4, !dbg !524
  ret ptr %16, !dbg !525
}

; Function Attrs: noinline nounwind optnone
define internal ptr @vatomicptr_xchg_rlx(ptr noundef %0, ptr noundef %1) #0 !dbg !526 {
  %3 = alloca ptr, align 4
  %4 = alloca ptr, align 4
  %5 = alloca ptr, align 4
  %6 = alloca i32, align 4
  store ptr %0, ptr %3, align 4
    #dbg_declare(ptr %3, !527, !DIExpression(), !528)
  store ptr %1, ptr %4, align 4
    #dbg_declare(ptr %4, !529, !DIExpression(), !530)
    #dbg_declare(ptr %5, !531, !DIExpression(), !532)
    #dbg_declare(ptr %6, !533, !DIExpression(), !534)
  %7 = load ptr, ptr %4, align 4, !dbg !535
  %8 = load ptr, ptr %3, align 4, !dbg !536
  %9 = getelementptr inbounds %struct.vatomicptr_s, ptr %8, i32 0, i32 0, !dbg !537
  %10 = call { ptr, i32 } asm sideeffect " \0A1:\0Aldrex $0, $3\0Astrex $1, $2, $3\0Acmp $1, #0 \0Abne 1b\0A \0A", "=&r,=&r,r,*Q,~{memory},~{cc}"(ptr %7, ptr elementtype(ptr) %9) #5, !dbg !538, !srcloc !539
  %11 = extractvalue { ptr, i32 } %10, 0, !dbg !538
  %12 = extractvalue { ptr, i32 } %10, 1, !dbg !538
  store ptr %11, ptr %5, align 4, !dbg !538
  store i32 %12, ptr %6, align 4, !dbg !538
  %13 = load ptr, ptr %5, align 4, !dbg !540
  ret ptr %13, !dbg !541
}

; Function Attrs: noinline nounwind optnone
define internal i32 @_cnalock_keep_lock_local() #0 !dbg !71 {
  %1 = load i32, ptr @_cnalock_keep_lock_local.cnt, align 4, !dbg !542
  %2 = add i32 %1, 1, !dbg !543
  %3 = urem i32 %2, 16384, !dbg !544
  store i32 %3, ptr @_cnalock_keep_lock_local.cnt, align 4, !dbg !545
  ret i32 %3, !dbg !546
}

; Function Attrs: noinline nounwind optnone
define internal ptr @_cnalock_find_successor(ptr noundef %0, i32 noundef %1) #0 !dbg !547 {
  %3 = alloca ptr, align 4
  %4 = alloca ptr, align 4
  %5 = alloca i32, align 4
  %6 = alloca ptr, align 4
  %7 = alloca i32, align 4
  %8 = alloca ptr, align 4
  %9 = alloca ptr, align 4
  %10 = alloca ptr, align 4
  %11 = alloca ptr, align 4
  %12 = alloca ptr, align 4
  store ptr %0, ptr %4, align 4
    #dbg_declare(ptr %4, !550, !DIExpression(), !551)
  store i32 %1, ptr %5, align 4
    #dbg_declare(ptr %5, !552, !DIExpression(), !553)
    #dbg_declare(ptr %6, !554, !DIExpression(), !555)
  %13 = load ptr, ptr %4, align 4, !dbg !556
  %14 = getelementptr inbounds %struct.cna_node_s, ptr %13, i32 0, i32 1, !dbg !557
  %15 = call ptr @vatomicptr_read_rlx(ptr noundef %14), !dbg !558
  store ptr %15, ptr %6, align 4, !dbg !555
    #dbg_declare(ptr %7, !559, !DIExpression(), !560)
  %16 = load ptr, ptr %4, align 4, !dbg !561
  %17 = getelementptr inbounds %struct.cna_node_s, ptr %16, i32 0, i32 2, !dbg !562
  %18 = call i32 @vatomic32_read_rlx(ptr noundef %17), !dbg !563
  store i32 %18, ptr %7, align 4, !dbg !560
  %19 = load i32, ptr %7, align 4, !dbg !564
  %20 = icmp eq i32 %19, -1, !dbg !566
  br i1 %20, label %21, label %23, !dbg !567

21:                                               ; preds = %2
  %22 = load i32, ptr %5, align 4, !dbg !568
  store i32 %22, ptr %7, align 4, !dbg !570
  br label %23, !dbg !571

23:                                               ; preds = %21, %2
    #dbg_declare(ptr %8, !572, !DIExpression(), !573)
  %24 = load ptr, ptr %6, align 4, !dbg !574
  store ptr %24, ptr %8, align 4, !dbg !573
    #dbg_declare(ptr %9, !575, !DIExpression(), !576)
  %25 = load ptr, ptr %6, align 4, !dbg !577
  store ptr %25, ptr %9, align 4, !dbg !576
    #dbg_declare(ptr %10, !578, !DIExpression(), !579)
  %26 = load ptr, ptr %6, align 4, !dbg !580
  store ptr %26, ptr %10, align 4, !dbg !582
  br label %27, !dbg !583

27:                                               ; preds = %39, %23
  %28 = load ptr, ptr %10, align 4, !dbg !584
  %29 = icmp ne ptr %28, null, !dbg !584
  br i1 %29, label %30, label %36, !dbg !586

30:                                               ; preds = %27
  %31 = load ptr, ptr %10, align 4, !dbg !587
  %32 = getelementptr inbounds %struct.cna_node_s, ptr %31, i32 0, i32 2, !dbg !588
  %33 = call i32 @vatomic32_read_rlx(ptr noundef %32), !dbg !589
  %34 = load i32, ptr %7, align 4, !dbg !590
  %35 = icmp ne i32 %33, %34, !dbg !591
  br label %36

36:                                               ; preds = %30, %27
  %37 = phi i1 [ false, %27 ], [ %35, %30 ], !dbg !592
  br i1 %37, label %38, label %44, !dbg !593

38:                                               ; preds = %36
  br label %39, !dbg !594

39:                                               ; preds = %38
  %40 = load ptr, ptr %10, align 4, !dbg !596
  store ptr %40, ptr %9, align 4, !dbg !597
  %41 = load ptr, ptr %10, align 4, !dbg !598
  %42 = getelementptr inbounds %struct.cna_node_s, ptr %41, i32 0, i32 1, !dbg !599
  %43 = call ptr @vatomicptr_read_acq(ptr noundef %42), !dbg !600
  store ptr %43, ptr %10, align 4, !dbg !601
  br label %27, !dbg !602, !llvm.loop !603

44:                                               ; preds = %36
  %45 = load ptr, ptr %10, align 4, !dbg !605
  %46 = icmp ne ptr %45, null, !dbg !605
  br i1 %46, label %48, label %47, !dbg !607

47:                                               ; preds = %44
  store ptr null, ptr %3, align 4, !dbg !608
  br label %74, !dbg !608

48:                                               ; preds = %44
  %49 = load ptr, ptr %10, align 4, !dbg !610
  %50 = load ptr, ptr %6, align 4, !dbg !612
  %51 = icmp eq ptr %49, %50, !dbg !613
  br i1 %51, label %52, label %54, !dbg !614

52:                                               ; preds = %48
  %53 = load ptr, ptr %6, align 4, !dbg !615
  store ptr %53, ptr %3, align 4, !dbg !617
  br label %74, !dbg !617

54:                                               ; preds = %48
    #dbg_declare(ptr %11, !618, !DIExpression(), !619)
  %55 = load ptr, ptr %4, align 4, !dbg !620
  %56 = getelementptr inbounds %struct.cna_node_s, ptr %55, i32 0, i32 0, !dbg !621
  %57 = call ptr @vatomicptr_read_rlx(ptr noundef %56), !dbg !622
  store ptr %57, ptr %11, align 4, !dbg !619
  %58 = load ptr, ptr %11, align 4, !dbg !623
  %59 = icmp ugt ptr %58, inttoptr (i32 1 to ptr), !dbg !625
  br i1 %59, label %60, label %66, !dbg !626

60:                                               ; preds = %54
    #dbg_declare(ptr %12, !627, !DIExpression(), !629)
  %61 = load ptr, ptr %11, align 4, !dbg !630
  %62 = getelementptr inbounds %struct.cna_node_s, ptr %61, i32 0, i32 1, !dbg !631
  %63 = load ptr, ptr %8, align 4, !dbg !632
  %64 = call ptr @vatomicptr_xchg_rlx(ptr noundef %62, ptr noundef %63), !dbg !633
  store ptr %64, ptr %12, align 4, !dbg !629
  %65 = load ptr, ptr %12, align 4, !dbg !634
  store ptr %65, ptr %8, align 4, !dbg !635
  br label %66, !dbg !636

66:                                               ; preds = %60, %54
  %67 = load ptr, ptr %9, align 4, !dbg !637
  %68 = getelementptr inbounds %struct.cna_node_s, ptr %67, i32 0, i32 1, !dbg !638
  %69 = load ptr, ptr %8, align 4, !dbg !639
  call void @vatomicptr_write_rlx(ptr noundef %68, ptr noundef %69), !dbg !640
  %70 = load ptr, ptr %4, align 4, !dbg !641
  %71 = getelementptr inbounds %struct.cna_node_s, ptr %70, i32 0, i32 0, !dbg !642
  %72 = load ptr, ptr %9, align 4, !dbg !643
  call void @vatomicptr_write_rlx(ptr noundef %71, ptr noundef %72), !dbg !644
  %73 = load ptr, ptr %10, align 4, !dbg !645
  store ptr %73, ptr %3, align 4, !dbg !646
  br label %74, !dbg !646

74:                                               ; preds = %66, %52, %47
  %75 = load ptr, ptr %3, align 4, !dbg !647
  ret ptr %75, !dbg !647
}

; Function Attrs: noinline nounwind optnone
define internal i32 @vatomic32_read_rlx(ptr noundef %0) #0 !dbg !648 {
  %2 = alloca ptr, align 4
  %3 = alloca i32, align 4
  store ptr %0, ptr %2, align 4
    #dbg_declare(ptr %2, !653, !DIExpression(), !654)
    #dbg_declare(ptr %3, !655, !DIExpression(), !656)
  %4 = load ptr, ptr %2, align 4, !dbg !657
  %5 = getelementptr inbounds %struct.vatomic32_s, ptr %4, i32 0, i32 0, !dbg !658
  %6 = call i32 asm sideeffect "ldr $0, $1 \0A\0A", "=&r,*Q,~{memory}"(ptr elementtype(i32) %5) #5, !dbg !659, !srcloc !660
  store i32 %6, ptr %3, align 4, !dbg !659
  %7 = load i32, ptr %3, align 4, !dbg !661
  ret i32 %7, !dbg !662
}

attributes #0 = { noinline nounwind optnone "frame-pointer"="all" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="generic" "target-features"="+armv7-a,+dsp,+fp64,+vfp2,+vfp2sp,+vfp3d16,+vfp3d16sp,-aes,-d32,-fp-armv8,-fp-armv8d16,-fp-armv8d16sp,-fp-armv8sp,-fp16,-fp16fml,-fullfp16,-neon,-sha2,-thumb-mode,-vfp3,-vfp3sp,-vfp4,-vfp4d16,-vfp4d16sp,-vfp4sp" }
attributes #1 = { cold noreturn nounwind "frame-pointer"="all" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="generic" "target-features"="+armv7-a,+dsp,+fp64,+vfp2,+vfp2sp,+vfp3d16,+vfp3d16sp,-aes,-d32,-fp-armv8,-fp-armv8d16,-fp-armv8d16sp,-fp-armv8sp,-fp16,-fp16fml,-fullfp16,-neon,-sha2,-thumb-mode,-vfp3,-vfp3sp,-vfp4,-vfp4d16,-vfp4d16sp,-vfp4sp" }
attributes #2 = { nounwind "frame-pointer"="all" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="generic" "target-features"="+armv7-a,+dsp,+fp64,+vfp2,+vfp2sp,+vfp3d16,+vfp3d16sp,-aes,-d32,-fp-armv8,-fp-armv8d16,-fp-armv8d16sp,-fp-armv8sp,-fp16,-fp16fml,-fullfp16,-neon,-sha2,-thumb-mode,-vfp3,-vfp3sp,-vfp4,-vfp4d16,-vfp4d16sp,-vfp4sp" }
attributes #3 = { "frame-pointer"="all" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="generic" "target-features"="+armv7-a,+dsp,+fp64,+vfp2,+vfp2sp,+vfp3d16,+vfp3d16sp,-aes,-d32,-fp-armv8,-fp-armv8d16,-fp-armv8d16sp,-fp-armv8sp,-fp16,-fp16fml,-fullfp16,-neon,-sha2,-thumb-mode,-vfp3,-vfp3sp,-vfp4,-vfp4d16,-vfp4d16sp,-vfp4sp" }
attributes #4 = { cold noreturn nounwind }
attributes #5 = { nounwind }

!llvm.dbg.cu = !{!2}
!llvm.module.flags = !{!74, !75, !76, !77, !78, !79, !80}
!llvm.ident = !{!81}

!0 = !DIGlobalVariableExpression(var: !1, expr: !DIExpression())
!1 = distinct !DIGlobalVariable(name: "g_cs_x", scope: !2, file: !36, line: 105, type: !28, isLocal: true, isDefinition: true)
!2 = distinct !DICompileUnit(language: DW_LANG_C11, file: !3, producer: "Debian clang version 19.1.7 (3+b1)", isOptimized: false, runtimeVersion: 0, emissionKind: FullDebug, retainedTypes: !4, globals: !33, splitDebugInlining: false, nameTableKind: None)
!3 = !DIFile(filename: "/opt/libvsync/test/spinlock/cnalock.c", directory: "/opt/dat3m", checksumkind: CSK_MD5, checksum: "e1d1f815fdae065e7d56f044531c15cc")
!4 = !{!5, !6, !11}
!5 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: null, size: 32)
!6 = !DIDerivedType(tag: DW_TAG_typedef, name: "vuintptr_t", file: !7, line: 45, baseType: !8)
!7 = !DIFile(filename: "libvsync/vatomic/include/vsync/vtypes.h", directory: "/opt", checksumkind: CSK_MD5, checksum: "0a645497e60a8b001027a35c80aef64e")
!8 = !DIDerivedType(tag: DW_TAG_typedef, name: "uintptr_t", file: !9, line: 85, baseType: !10)
!9 = !DIFile(filename: "/usr/arm-linux-gnueabihf/include/stdint.h", directory: "", checksumkind: CSK_MD5, checksum: "a010b332c1b55b6d664dc31f0502baaf")
!10 = !DIBasicType(name: "unsigned int", size: 32, encoding: DW_ATE_unsigned)
!11 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !12, size: 32)
!12 = !DIDerivedType(tag: DW_TAG_typedef, name: "cna_node_t", file: !13, line: 34, baseType: !14)
!13 = !DIFile(filename: "libvsync/include/vsync/spinlock/cnalock.h", directory: "/opt", checksumkind: CSK_MD5, checksum: "dff71c1bc7d0265468f341c2ad207a8d")
!14 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "cna_node_s", file: !13, line: 30, size: 1024, align: 1024, elements: !15)
!15 = !{!16, !22, !23}
!16 = !DIDerivedType(tag: DW_TAG_member, name: "spin", scope: !14, file: !13, line: 31, baseType: !17, size: 32, align: 32)
!17 = !DIDerivedType(tag: DW_TAG_typedef, name: "vatomicptr_t", file: !18, line: 45, baseType: !19)
!18 = !DIFile(filename: "libvsync/vatomic/include/vsync/atomic/internal/types.h", directory: "/opt", checksumkind: CSK_MD5, checksum: "4649bfff29481cecec17d9044409fd19")
!19 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "vatomicptr_s", file: !18, line: 43, size: 32, align: 32, elements: !20)
!20 = !{!21}
!21 = !DIDerivedType(tag: DW_TAG_member, name: "_v", scope: !19, file: !18, line: 44, baseType: !5, size: 32)
!22 = !DIDerivedType(tag: DW_TAG_member, name: "next", scope: !14, file: !13, line: 32, baseType: !17, size: 32, align: 32, offset: 32)
!23 = !DIDerivedType(tag: DW_TAG_member, name: "node", scope: !14, file: !13, line: 33, baseType: !24, size: 32, align: 32, offset: 64)
!24 = !DIDerivedType(tag: DW_TAG_typedef, name: "vatomic32_t", file: !18, line: 35, baseType: !25)
!25 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "vatomic32_s", file: !18, line: 33, size: 32, align: 32, elements: !26)
!26 = !{!27}
!27 = !DIDerivedType(tag: DW_TAG_member, name: "_v", scope: !25, file: !18, line: 34, baseType: !28, size: 32)
!28 = !DIDerivedType(tag: DW_TAG_typedef, name: "vuint32_t", file: !7, line: 43, baseType: !29)
!29 = !DIDerivedType(tag: DW_TAG_typedef, name: "uint32_t", file: !30, line: 26, baseType: !31)
!30 = !DIFile(filename: "/usr/arm-linux-gnueabihf/include/bits/stdint-uintn.h", directory: "", checksumkind: CSK_MD5, checksum: "006a4d9ce94ea5734db820ef3fdd4790")
!31 = !DIDerivedType(tag: DW_TAG_typedef, name: "__uint32_t", file: !32, line: 42, baseType: !10)
!32 = !DIFile(filename: "/usr/arm-linux-gnueabihf/include/bits/types.h", directory: "", checksumkind: CSK_MD5, checksum: "0737a53e1b85eab0e0ba9675962d13f4")
!33 = !{!34, !41, !46, !50, !55, !62, !0, !67, !69}
!34 = !DIGlobalVariableExpression(var: !35, expr: !DIExpression())
!35 = distinct !DIGlobalVariable(scope: null, file: !36, line: 117, type: !37, isLocal: true, isDefinition: true)
!36 = !DIFile(filename: "libvsync/test/include/test/boilerplate/lock.h", directory: "/opt", checksumkind: CSK_MD5, checksum: "626073edf362a45241492ee04d206b12")
!37 = !DICompositeType(tag: DW_TAG_array_type, baseType: !38, size: 136, elements: !39)
!38 = !DIBasicType(name: "char", size: 8, encoding: DW_ATE_unsigned_char)
!39 = !{!40}
!40 = !DISubrange(count: 17)
!41 = !DIGlobalVariableExpression(var: !42, expr: !DIExpression())
!42 = distinct !DIGlobalVariable(scope: null, file: !36, line: 117, type: !43, isLocal: true, isDefinition: true)
!43 = !DICompositeType(tag: DW_TAG_array_type, baseType: !38, size: 408, elements: !44)
!44 = !{!45}
!45 = !DISubrange(count: 51)
!46 = !DIGlobalVariableExpression(var: !47, expr: !DIExpression())
!47 = distinct !DIGlobalVariable(scope: null, file: !36, line: 117, type: !48, isLocal: true, isDefinition: true)
!48 = !DICompositeType(tag: DW_TAG_array_type, baseType: !49, size: 136, elements: !39)
!49 = !DIDerivedType(tag: DW_TAG_const_type, baseType: !38)
!50 = !DIGlobalVariableExpression(var: !51, expr: !DIExpression())
!51 = distinct !DIGlobalVariable(scope: null, file: !36, line: 118, type: !52, isLocal: true, isDefinition: true)
!52 = !DICompositeType(tag: DW_TAG_array_type, baseType: !38, size: 176, elements: !53)
!53 = !{!54}
!54 = !DISubrange(count: 22)
!55 = !DIGlobalVariableExpression(var: !56, expr: !DIExpression())
!56 = distinct !DIGlobalVariable(name: "lock", scope: !2, file: !57, line: 17, type: !58, isLocal: false, isDefinition: true)
!57 = !DIFile(filename: "libvsync/test/spinlock/cnalock.c", directory: "/opt", checksumkind: CSK_MD5, checksum: "e1d1f815fdae065e7d56f044531c15cc")
!58 = !DIDerivedType(tag: DW_TAG_typedef, name: "cnalock_t", file: !13, line: 38, baseType: !59)
!59 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "cnalock_s", file: !13, line: 36, size: 32, elements: !60)
!60 = !{!61}
!61 = !DIDerivedType(tag: DW_TAG_member, name: "tail", scope: !59, file: !13, line: 37, baseType: !17, size: 32, align: 32)
!62 = !DIGlobalVariableExpression(var: !63, expr: !DIExpression())
!63 = distinct !DIGlobalVariable(name: "nodes", scope: !2, file: !57, line: 18, type: !64, isLocal: false, isDefinition: true)
!64 = !DICompositeType(tag: DW_TAG_array_type, baseType: !14, size: 5120, align: 1024, elements: !65)
!65 = !{!66}
!66 = !DISubrange(count: 5)
!67 = !DIGlobalVariableExpression(var: !68, expr: !DIExpression())
!68 = distinct !DIGlobalVariable(name: "g_cs_y", scope: !2, file: !36, line: 106, type: !28, isLocal: true, isDefinition: true)
!69 = !DIGlobalVariableExpression(var: !70, expr: !DIExpression())
!70 = distinct !DIGlobalVariable(name: "cnt", scope: !71, file: !13, line: 106, type: !28, isLocal: true, isDefinition: true)
!71 = distinct !DISubprogram(name: "_cnalock_keep_lock_local", scope: !13, file: !13, line: 101, type: !72, scopeLine: 102, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2)
!72 = !DISubroutineType(types: !73)
!73 = !{!28}
!74 = !{i32 7, !"Dwarf Version", i32 5}
!75 = !{i32 2, !"Debug Info Version", i32 3}
!76 = !{i32 1, !"wchar_size", i32 4}
!77 = !{i32 1, !"min_enum_size", i32 4}
!78 = !{i32 8, !"PIC Level", i32 2}
!79 = !{i32 7, !"PIE Level", i32 2}
!80 = !{i32 7, !"frame-pointer", i32 2}
!81 = !{!"Debian clang version 19.1.7 (3+b1)"}
!82 = distinct !DISubprogram(name: "init", scope: !36, file: !36, line: 73, type: !83, scopeLine: 74, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !2)
!83 = !DISubroutineType(types: !84)
!84 = !{null}
!85 = !DILocation(line: 75, column: 1, scope: !82)
!86 = distinct !DISubprogram(name: "fini", scope: !36, file: !36, line: 91, type: !83, scopeLine: 92, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !2)
!87 = !DILocation(line: 93, column: 1, scope: !86)
!88 = distinct !DISubprogram(name: "cs", scope: !36, file: !36, line: 109, type: !83, scopeLine: 110, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !2)
!89 = !DILocation(line: 111, column: 11, scope: !88)
!90 = !DILocation(line: 112, column: 11, scope: !88)
!91 = !DILocation(line: 113, column: 1, scope: !88)
!92 = distinct !DISubprogram(name: "check", scope: !36, file: !36, line: 115, type: !83, scopeLine: 116, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !2)
!93 = !DILocation(line: 117, column: 5, scope: !94)
!94 = distinct !DILexicalBlock(scope: !95, file: !36, line: 117, column: 5)
!95 = distinct !DILexicalBlock(scope: !92, file: !36, line: 117, column: 5)
!96 = !DILocation(line: 117, column: 5, scope: !95)
!97 = !DILocation(line: 118, column: 5, scope: !98)
!98 = distinct !DILexicalBlock(scope: !99, file: !36, line: 118, column: 5)
!99 = distinct !DILexicalBlock(scope: !92, file: !36, line: 118, column: 5)
!100 = !DILocation(line: 118, column: 5, scope: !99)
!101 = !DILocation(line: 119, column: 1, scope: !92)
!102 = distinct !DISubprogram(name: "main", scope: !36, file: !36, line: 145, type: !103, scopeLine: 146, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !2, retainedNodes: !106)
!103 = !DISubroutineType(types: !104)
!104 = !{!105}
!105 = !DIBasicType(name: "int", size: 32, encoding: DW_ATE_signed)
!106 = !{}
!107 = !DILocalVariable(name: "t", scope: !102, file: !36, line: 147, type: !108)
!108 = !DICompositeType(tag: DW_TAG_array_type, baseType: !109, size: 160, elements: !65)
!109 = !DIDerivedType(tag: DW_TAG_typedef, name: "pthread_t", file: !110, line: 27, baseType: !111)
!110 = !DIFile(filename: "/usr/arm-linux-gnueabihf/include/bits/pthreadtypes.h", directory: "", checksumkind: CSK_MD5, checksum: "8e06fe5d0f3f3d4ee6a7a8929dd2b809")
!111 = !DIBasicType(name: "unsigned long", size: 32, encoding: DW_ATE_unsigned)
!112 = !DILocation(line: 147, column: 15, scope: !102)
!113 = !DILocation(line: 154, column: 5, scope: !102)
!114 = !DILocalVariable(name: "i", scope: !115, file: !36, line: 156, type: !6)
!115 = distinct !DILexicalBlock(scope: !102, file: !36, line: 156, column: 5)
!116 = !DILocation(line: 156, column: 21, scope: !115)
!117 = !DILocation(line: 156, column: 10, scope: !115)
!118 = !DILocation(line: 156, column: 28, scope: !119)
!119 = distinct !DILexicalBlock(scope: !115, file: !36, line: 156, column: 5)
!120 = !DILocation(line: 156, column: 30, scope: !119)
!121 = !DILocation(line: 156, column: 5, scope: !115)
!122 = !DILocation(line: 157, column: 33, scope: !123)
!123 = distinct !DILexicalBlock(scope: !119, file: !36, line: 156, column: 47)
!124 = !DILocation(line: 157, column: 31, scope: !123)
!125 = !DILocation(line: 157, column: 53, scope: !123)
!126 = !DILocation(line: 157, column: 45, scope: !123)
!127 = !DILocation(line: 157, column: 15, scope: !123)
!128 = !DILocation(line: 158, column: 5, scope: !123)
!129 = !DILocation(line: 156, column: 43, scope: !119)
!130 = !DILocation(line: 156, column: 5, scope: !119)
!131 = distinct !{!131, !121, !132, !133}
!132 = !DILocation(line: 158, column: 5, scope: !115)
!133 = !{!"llvm.loop.mustprogress"}
!134 = !DILocation(line: 160, column: 5, scope: !102)
!135 = !DILocalVariable(name: "i", scope: !136, file: !36, line: 162, type: !6)
!136 = distinct !DILexicalBlock(scope: !102, file: !36, line: 162, column: 5)
!137 = !DILocation(line: 162, column: 21, scope: !136)
!138 = !DILocation(line: 162, column: 10, scope: !136)
!139 = !DILocation(line: 162, column: 28, scope: !140)
!140 = distinct !DILexicalBlock(scope: !136, file: !36, line: 162, column: 5)
!141 = !DILocation(line: 162, column: 30, scope: !140)
!142 = !DILocation(line: 162, column: 5, scope: !136)
!143 = !DILocation(line: 163, column: 30, scope: !144)
!144 = distinct !DILexicalBlock(scope: !140, file: !36, line: 162, column: 47)
!145 = !DILocation(line: 163, column: 28, scope: !144)
!146 = !DILocation(line: 163, column: 15, scope: !144)
!147 = !DILocation(line: 164, column: 5, scope: !144)
!148 = !DILocation(line: 162, column: 43, scope: !140)
!149 = !DILocation(line: 162, column: 5, scope: !140)
!150 = distinct !{!150, !142, !151, !133}
!151 = !DILocation(line: 164, column: 5, scope: !136)
!152 = !DILocation(line: 171, column: 5, scope: !102)
!153 = !DILocation(line: 172, column: 5, scope: !102)
!154 = !DILocation(line: 174, column: 5, scope: !102)
!155 = distinct !DISubprogram(name: "run", scope: !36, file: !36, line: 123, type: !156, scopeLine: 124, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2, retainedNodes: !106)
!156 = !DISubroutineType(types: !157)
!157 = !{!5, !5}
!158 = !DILocalVariable(name: "arg", arg: 1, scope: !155, file: !36, line: 123, type: !5)
!159 = !DILocation(line: 123, column: 11, scope: !155)
!160 = !DILocalVariable(name: "tid", scope: !155, file: !36, line: 125, type: !28)
!161 = !DILocation(line: 125, column: 15, scope: !155)
!162 = !DILocation(line: 125, column: 33, scope: !155)
!163 = !DILocation(line: 125, column: 21, scope: !155)
!164 = !DILocalVariable(name: "i", scope: !165, file: !36, line: 129, type: !105)
!165 = distinct !DILexicalBlock(scope: !155, file: !36, line: 129, column: 5)
!166 = !DILocation(line: 129, column: 14, scope: !165)
!167 = !DILocation(line: 129, column: 10, scope: !165)
!168 = !DILocation(line: 129, column: 21, scope: !169)
!169 = distinct !DILexicalBlock(scope: !165, file: !36, line: 129, column: 5)
!170 = !DILocation(line: 129, column: 23, scope: !169)
!171 = !DILocation(line: 129, column: 28, scope: !169)
!172 = !DILocation(line: 129, column: 31, scope: !169)
!173 = !DILocation(line: 0, scope: !169)
!174 = !DILocation(line: 129, column: 5, scope: !165)
!175 = !DILocalVariable(name: "j", scope: !176, file: !36, line: 133, type: !105)
!176 = distinct !DILexicalBlock(scope: !177, file: !36, line: 133, column: 9)
!177 = distinct !DILexicalBlock(scope: !169, file: !36, line: 129, column: 63)
!178 = !DILocation(line: 133, column: 18, scope: !176)
!179 = !DILocation(line: 133, column: 14, scope: !176)
!180 = !DILocation(line: 133, column: 25, scope: !181)
!181 = distinct !DILexicalBlock(scope: !176, file: !36, line: 133, column: 9)
!182 = !DILocation(line: 133, column: 27, scope: !181)
!183 = !DILocation(line: 133, column: 32, scope: !181)
!184 = !DILocation(line: 133, column: 35, scope: !181)
!185 = !DILocation(line: 0, scope: !181)
!186 = !DILocation(line: 133, column: 9, scope: !176)
!187 = !DILocation(line: 134, column: 21, scope: !188)
!188 = distinct !DILexicalBlock(scope: !181, file: !36, line: 133, column: 67)
!189 = !DILocation(line: 134, column: 13, scope: !188)
!190 = !DILocation(line: 135, column: 13, scope: !188)
!191 = !DILocation(line: 136, column: 9, scope: !188)
!192 = !DILocation(line: 133, column: 63, scope: !181)
!193 = !DILocation(line: 133, column: 9, scope: !181)
!194 = distinct !{!194, !186, !195, !133}
!195 = !DILocation(line: 136, column: 9, scope: !176)
!196 = !DILocalVariable(name: "j", scope: !197, file: !36, line: 137, type: !105)
!197 = distinct !DILexicalBlock(scope: !177, file: !36, line: 137, column: 9)
!198 = !DILocation(line: 137, column: 18, scope: !197)
!199 = !DILocation(line: 137, column: 14, scope: !197)
!200 = !DILocation(line: 137, column: 25, scope: !201)
!201 = distinct !DILexicalBlock(scope: !197, file: !36, line: 137, column: 9)
!202 = !DILocation(line: 137, column: 27, scope: !201)
!203 = !DILocation(line: 137, column: 32, scope: !201)
!204 = !DILocation(line: 137, column: 35, scope: !201)
!205 = !DILocation(line: 0, scope: !201)
!206 = !DILocation(line: 137, column: 9, scope: !197)
!207 = !DILocation(line: 138, column: 21, scope: !208)
!208 = distinct !DILexicalBlock(scope: !201, file: !36, line: 137, column: 67)
!209 = !DILocation(line: 138, column: 13, scope: !208)
!210 = !DILocation(line: 139, column: 9, scope: !208)
!211 = !DILocation(line: 137, column: 63, scope: !201)
!212 = !DILocation(line: 137, column: 9, scope: !201)
!213 = distinct !{!213, !206, !214, !133}
!214 = !DILocation(line: 139, column: 9, scope: !197)
!215 = !DILocation(line: 140, column: 5, scope: !177)
!216 = !DILocation(line: 129, column: 59, scope: !169)
!217 = !DILocation(line: 129, column: 5, scope: !169)
!218 = distinct !{!218, !174, !219, !133}
!219 = !DILocation(line: 140, column: 5, scope: !165)
!220 = !DILocation(line: 141, column: 5, scope: !155)
!221 = distinct !DISubprogram(name: "post", scope: !57, file: !57, line: 21, type: !83, scopeLine: 22, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !2)
!222 = !DILocation(line: 26, column: 1, scope: !221)
!223 = distinct !DISubprogram(name: "acquire", scope: !57, file: !57, line: 31, type: !224, scopeLine: 32, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !2, retainedNodes: !106)
!224 = !DISubroutineType(types: !225)
!225 = !{null, !28}
!226 = !DILocalVariable(name: "tid", arg: 1, scope: !223, file: !57, line: 31, type: !28)
!227 = !DILocation(line: 31, column: 19, scope: !223)
!228 = !DILocation(line: 33, column: 35, scope: !223)
!229 = !DILocation(line: 33, column: 29, scope: !223)
!230 = !DILocation(line: 33, column: 41, scope: !223)
!231 = !DILocation(line: 33, column: 5, scope: !223)
!232 = !DILocation(line: 34, column: 1, scope: !223)
!233 = distinct !DISubprogram(name: "cnalock_acquire", scope: !13, file: !13, line: 73, type: !234, scopeLine: 74, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2, retainedNodes: !106)
!234 = !DISubroutineType(types: !235)
!235 = !{null, !236, !11, !28}
!236 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !58, size: 32)
!237 = !DILocalVariable(name: "lock", arg: 1, scope: !233, file: !13, line: 73, type: !236)
!238 = !DILocation(line: 73, column: 28, scope: !233)
!239 = !DILocalVariable(name: "me", arg: 2, scope: !233, file: !13, line: 73, type: !11)
!240 = !DILocation(line: 73, column: 46, scope: !233)
!241 = !DILocalVariable(name: "numa_node", arg: 3, scope: !233, file: !13, line: 73, type: !28)
!242 = !DILocation(line: 73, column: 60, scope: !233)
!243 = !DILocation(line: 75, column: 27, scope: !233)
!244 = !DILocation(line: 75, column: 31, scope: !233)
!245 = !DILocation(line: 75, column: 5, scope: !233)
!246 = !DILocation(line: 76, column: 27, scope: !233)
!247 = !DILocation(line: 76, column: 31, scope: !233)
!248 = !DILocation(line: 76, column: 5, scope: !233)
!249 = !DILocation(line: 77, column: 26, scope: !233)
!250 = !DILocation(line: 77, column: 30, scope: !233)
!251 = !DILocation(line: 77, column: 5, scope: !233)
!252 = !DILocalVariable(name: "tail", scope: !233, file: !13, line: 80, type: !11)
!253 = !DILocation(line: 80, column: 17, scope: !233)
!254 = !DILocation(line: 80, column: 41, scope: !233)
!255 = !DILocation(line: 80, column: 47, scope: !233)
!256 = !DILocation(line: 80, column: 53, scope: !233)
!257 = !DILocation(line: 80, column: 24, scope: !233)
!258 = !DILocation(line: 82, column: 10, scope: !259)
!259 = distinct !DILexicalBlock(scope: !233, file: !13, line: 82, column: 9)
!260 = !DILocation(line: 82, column: 9, scope: !233)
!261 = !DILocation(line: 83, column: 31, scope: !262)
!262 = distinct !DILexicalBlock(scope: !259, file: !13, line: 82, column: 16)
!263 = !DILocation(line: 83, column: 35, scope: !262)
!264 = !DILocation(line: 83, column: 9, scope: !262)
!265 = !DILocation(line: 84, column: 9, scope: !262)
!266 = !DILocation(line: 87, column: 26, scope: !233)
!267 = !DILocation(line: 87, column: 30, scope: !233)
!268 = !DILocation(line: 87, column: 36, scope: !233)
!269 = !DILocation(line: 87, column: 5, scope: !233)
!270 = !DILocation(line: 90, column: 27, scope: !233)
!271 = !DILocation(line: 90, column: 33, scope: !233)
!272 = !DILocation(line: 90, column: 39, scope: !233)
!273 = !DILocation(line: 90, column: 5, scope: !233)
!274 = !DILocation(line: 92, column: 31, scope: !233)
!275 = !DILocation(line: 92, column: 35, scope: !233)
!276 = !DILocation(line: 92, column: 5, scope: !233)
!277 = !DILocation(line: 93, column: 1, scope: !233)
!278 = distinct !DISubprogram(name: "release", scope: !57, file: !57, line: 37, type: !224, scopeLine: 38, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !2, retainedNodes: !106)
!279 = !DILocalVariable(name: "tid", arg: 1, scope: !278, file: !57, line: 37, type: !28)
!280 = !DILocation(line: 37, column: 19, scope: !278)
!281 = !DILocation(line: 39, column: 35, scope: !278)
!282 = !DILocation(line: 39, column: 29, scope: !278)
!283 = !DILocation(line: 39, column: 41, scope: !278)
!284 = !DILocation(line: 39, column: 5, scope: !278)
!285 = !DILocation(line: 40, column: 1, scope: !278)
!286 = distinct !DISubprogram(name: "cnalock_release", scope: !13, file: !13, line: 169, type: !234, scopeLine: 170, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2, retainedNodes: !106)
!287 = !DILocalVariable(name: "lock", arg: 1, scope: !286, file: !13, line: 169, type: !236)
!288 = !DILocation(line: 169, column: 28, scope: !286)
!289 = !DILocalVariable(name: "me", arg: 2, scope: !286, file: !13, line: 169, type: !11)
!290 = !DILocation(line: 169, column: 46, scope: !286)
!291 = !DILocalVariable(name: "numa_node", arg: 3, scope: !286, file: !13, line: 169, type: !28)
!292 = !DILocation(line: 169, column: 60, scope: !286)
!293 = !DILocalVariable(name: "next", scope: !286, file: !13, line: 171, type: !11)
!294 = !DILocation(line: 171, column: 17, scope: !286)
!295 = !DILocation(line: 171, column: 45, scope: !286)
!296 = !DILocation(line: 171, column: 49, scope: !286)
!297 = !DILocation(line: 171, column: 24, scope: !286)
!298 = !DILocalVariable(name: "spin", scope: !286, file: !13, line: 172, type: !11)
!299 = !DILocation(line: 172, column: 17, scope: !286)
!300 = !DILocation(line: 172, column: 45, scope: !286)
!301 = !DILocation(line: 172, column: 49, scope: !286)
!302 = !DILocation(line: 172, column: 24, scope: !286)
!303 = !DILocation(line: 174, column: 10, scope: !304)
!304 = distinct !DILexicalBlock(scope: !286, file: !13, line: 174, column: 9)
!305 = !DILocation(line: 174, column: 9, scope: !286)
!306 = !DILocation(line: 176, column: 13, scope: !307)
!307 = distinct !DILexicalBlock(scope: !308, file: !13, line: 176, column: 13)
!308 = distinct !DILexicalBlock(scope: !304, file: !13, line: 174, column: 16)
!309 = !DILocation(line: 176, column: 18, scope: !307)
!310 = !DILocation(line: 176, column: 13, scope: !308)
!311 = !DILocation(line: 179, column: 41, scope: !312)
!312 = distinct !DILexicalBlock(scope: !313, file: !13, line: 179, column: 17)
!313 = distinct !DILexicalBlock(scope: !307, file: !13, line: 176, column: 32)
!314 = !DILocation(line: 179, column: 47, scope: !312)
!315 = !DILocation(line: 179, column: 53, scope: !312)
!316 = !DILocation(line: 179, column: 17, scope: !312)
!317 = !DILocation(line: 179, column: 66, scope: !312)
!318 = !DILocation(line: 179, column: 63, scope: !312)
!319 = !DILocation(line: 179, column: 17, scope: !313)
!320 = !DILocation(line: 180, column: 17, scope: !321)
!321 = distinct !DILexicalBlock(scope: !312, file: !13, line: 179, column: 70)
!322 = !DILocation(line: 182, column: 9, scope: !313)
!323 = !DILocalVariable(name: "sec_tail", scope: !324, file: !13, line: 183, type: !11)
!324 = distinct !DILexicalBlock(scope: !307, file: !13, line: 182, column: 16)
!325 = !DILocation(line: 183, column: 25, scope: !324)
!326 = !DILocation(line: 183, column: 36, scope: !324)
!327 = !DILocalVariable(name: "sec_head", scope: !324, file: !13, line: 185, type: !11)
!328 = !DILocation(line: 185, column: 25, scope: !324)
!329 = !DILocation(line: 185, column: 57, scope: !324)
!330 = !DILocation(line: 185, column: 67, scope: !324)
!331 = !DILocation(line: 185, column: 36, scope: !324)
!332 = !DILocation(line: 188, column: 41, scope: !333)
!333 = distinct !DILexicalBlock(scope: !324, file: !13, line: 188, column: 17)
!334 = !DILocation(line: 188, column: 47, scope: !333)
!335 = !DILocation(line: 188, column: 53, scope: !333)
!336 = !DILocation(line: 188, column: 57, scope: !333)
!337 = !DILocation(line: 188, column: 17, scope: !333)
!338 = !DILocation(line: 188, column: 70, scope: !333)
!339 = !DILocation(line: 188, column: 67, scope: !333)
!340 = !DILocation(line: 188, column: 17, scope: !324)
!341 = !DILocation(line: 190, column: 39, scope: !342)
!342 = distinct !DILexicalBlock(scope: !333, file: !13, line: 188, column: 74)
!343 = !DILocation(line: 190, column: 49, scope: !342)
!344 = !DILocation(line: 190, column: 17, scope: !342)
!345 = !DILocation(line: 191, column: 17, scope: !342)
!346 = !DILocation(line: 194, column: 35, scope: !324)
!347 = !DILocation(line: 194, column: 45, scope: !324)
!348 = !DILocation(line: 194, column: 51, scope: !324)
!349 = !DILocation(line: 194, column: 13, scope: !324)
!350 = !DILocation(line: 196, column: 42, scope: !308)
!351 = !DILocation(line: 196, column: 46, scope: !308)
!352 = !DILocation(line: 196, column: 16, scope: !308)
!353 = !DILocation(line: 196, column: 14, scope: !308)
!354 = !DILocation(line: 197, column: 5, scope: !308)
!355 = !DILocalVariable(name: "succ", scope: !286, file: !13, line: 198, type: !11)
!356 = !DILocation(line: 198, column: 17, scope: !286)
!357 = !DILocalVariable(name: "value", scope: !286, file: !13, line: 199, type: !5)
!358 = !DILocation(line: 199, column: 11, scope: !286)
!359 = !DILocalVariable(name: "keep_lock", scope: !286, file: !13, line: 201, type: !28)
!360 = !DILocation(line: 201, column: 15, scope: !286)
!361 = !DILocation(line: 201, column: 27, scope: !286)
!362 = !DILocation(line: 202, column: 9, scope: !363)
!363 = distinct !DILexicalBlock(scope: !286, file: !13, line: 202, column: 9)
!364 = !DILocation(line: 202, column: 9, scope: !286)
!365 = !DILocation(line: 203, column: 40, scope: !366)
!366 = distinct !DILexicalBlock(scope: !363, file: !13, line: 202, column: 20)
!367 = !DILocation(line: 203, column: 44, scope: !366)
!368 = !DILocation(line: 203, column: 16, scope: !366)
!369 = !DILocation(line: 203, column: 14, scope: !366)
!370 = !DILocation(line: 204, column: 37, scope: !366)
!371 = !DILocation(line: 204, column: 41, scope: !366)
!372 = !DILocation(line: 204, column: 16, scope: !366)
!373 = !DILocation(line: 204, column: 14, scope: !366)
!374 = !DILocation(line: 206, column: 5, scope: !366)
!375 = !DILocation(line: 208, column: 9, scope: !376)
!376 = distinct !DILexicalBlock(scope: !286, file: !13, line: 208, column: 9)
!377 = !DILocation(line: 208, column: 19, scope: !376)
!378 = !DILocation(line: 208, column: 22, scope: !376)
!379 = !DILocation(line: 208, column: 9, scope: !286)
!380 = !DILocation(line: 209, column: 17, scope: !381)
!381 = distinct !DILexicalBlock(scope: !376, file: !13, line: 208, column: 28)
!382 = !DILocation(line: 209, column: 15, scope: !381)
!383 = !DILocation(line: 210, column: 5, scope: !381)
!384 = !DILocation(line: 210, column: 16, scope: !385)
!385 = distinct !DILexicalBlock(scope: !376, file: !13, line: 210, column: 16)
!386 = !DILocation(line: 210, column: 21, scope: !385)
!387 = !DILocation(line: 210, column: 16, scope: !376)
!388 = !DILocation(line: 214, column: 37, scope: !389)
!389 = distinct !DILexicalBlock(scope: !385, file: !13, line: 210, column: 40)
!390 = !DILocation(line: 214, column: 43, scope: !389)
!391 = !DILocation(line: 214, column: 49, scope: !389)
!392 = !DILocation(line: 214, column: 16, scope: !389)
!393 = !DILocation(line: 214, column: 14, scope: !389)
!394 = !DILocation(line: 215, column: 5, scope: !389)
!395 = !DILocation(line: 216, column: 16, scope: !396)
!396 = distinct !DILexicalBlock(scope: !385, file: !13, line: 215, column: 12)
!397 = !DILocation(line: 216, column: 14, scope: !396)
!398 = !DILocation(line: 219, column: 27, scope: !286)
!399 = !DILocation(line: 219, column: 33, scope: !286)
!400 = !DILocation(line: 219, column: 39, scope: !286)
!401 = !DILocation(line: 219, column: 5, scope: !286)
!402 = !DILocation(line: 220, column: 1, scope: !286)
!403 = distinct !DISubprogram(name: "vatomicptr_write_rlx", scope: !404, file: !404, line: 322, type: !405, scopeLine: 323, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2, retainedNodes: !106)
!404 = !DIFile(filename: "libvsync/vatomic/include/vsync/atomic/internal/arm32_v7.h", directory: "/opt", checksumkind: CSK_MD5, checksum: "8ee951cf1b7ef2fdbe0e98d85192720a")
!405 = !DISubroutineType(types: !406)
!406 = !{null, !407, !5}
!407 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !17, size: 32)
!408 = !DILocalVariable(name: "a", arg: 1, scope: !403, file: !404, line: 322, type: !407)
!409 = !DILocation(line: 322, column: 36, scope: !403)
!410 = !DILocalVariable(name: "v", arg: 2, scope: !403, file: !404, line: 322, type: !5)
!411 = !DILocation(line: 322, column: 45, scope: !403)
!412 = !DILocation(line: 329, column: 19, scope: !403)
!413 = !DILocation(line: 329, column: 31, scope: !403)
!414 = !DILocation(line: 329, column: 34, scope: !403)
!415 = !DILocation(line: 324, column: 5, scope: !403)
!416 = !{i64 403050, i64 403065, i64 403092}
!417 = !DILocation(line: 331, column: 1, scope: !403)
!418 = distinct !DISubprogram(name: "vatomic32_write_rlx", scope: !404, file: !404, line: 271, type: !419, scopeLine: 272, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2, retainedNodes: !106)
!419 = !DISubroutineType(types: !420)
!420 = !{null, !421, !28}
!421 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !24, size: 32)
!422 = !DILocalVariable(name: "a", arg: 1, scope: !418, file: !404, line: 271, type: !421)
!423 = !DILocation(line: 271, column: 34, scope: !418)
!424 = !DILocalVariable(name: "v", arg: 2, scope: !418, file: !404, line: 271, type: !28)
!425 = !DILocation(line: 271, column: 47, scope: !418)
!426 = !DILocation(line: 278, column: 19, scope: !418)
!427 = !DILocation(line: 278, column: 31, scope: !418)
!428 = !DILocation(line: 278, column: 34, scope: !418)
!429 = !DILocation(line: 273, column: 5, scope: !418)
!430 = !{i64 401638, i64 401653, i64 401680}
!431 = !DILocation(line: 280, column: 1, scope: !418)
!432 = distinct !DISubprogram(name: "vatomicptr_xchg", scope: !404, file: !404, line: 504, type: !433, scopeLine: 505, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2, retainedNodes: !106)
!433 = !DISubroutineType(types: !434)
!434 = !{!5, !407, !5}
!435 = !DILocalVariable(name: "a", arg: 1, scope: !432, file: !404, line: 504, type: !407)
!436 = !DILocation(line: 504, column: 31, scope: !432)
!437 = !DILocalVariable(name: "v", arg: 2, scope: !432, file: !404, line: 504, type: !5)
!438 = !DILocation(line: 504, column: 40, scope: !432)
!439 = !DILocalVariable(name: "old", scope: !432, file: !404, line: 506, type: !5)
!440 = !DILocation(line: 506, column: 11, scope: !432)
!441 = !DILocalVariable(name: "tmp", scope: !432, file: !404, line: 507, type: !28)
!442 = !DILocation(line: 507, column: 15, scope: !432)
!443 = !DILocation(line: 517, column: 22, scope: !432)
!444 = !DILocation(line: 517, column: 34, scope: !432)
!445 = !DILocation(line: 517, column: 37, scope: !432)
!446 = !DILocation(line: 508, column: 5, scope: !432)
!447 = !{i64 408289, i64 408311, i64 408326, i64 408358, i64 408398, i64 408426, i64 408445}
!448 = !DILocation(line: 519, column: 12, scope: !432)
!449 = !DILocation(line: 519, column: 5, scope: !432)
!450 = distinct !DISubprogram(name: "vatomicptr_write_rel", scope: !404, file: !404, line: 305, type: !405, scopeLine: 306, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2, retainedNodes: !106)
!451 = !DILocalVariable(name: "a", arg: 1, scope: !450, file: !404, line: 305, type: !407)
!452 = !DILocation(line: 305, column: 36, scope: !450)
!453 = !DILocalVariable(name: "v", arg: 2, scope: !450, file: !404, line: 305, type: !5)
!454 = !DILocation(line: 305, column: 45, scope: !450)
!455 = !DILocation(line: 312, column: 19, scope: !450)
!456 = !DILocation(line: 312, column: 31, scope: !450)
!457 = !DILocation(line: 312, column: 34, scope: !450)
!458 = !DILocation(line: 307, column: 5, scope: !450)
!459 = !{i64 402574, i64 402596, i64 402623}
!460 = !DILocation(line: 314, column: 1, scope: !450)
!461 = distinct !DISubprogram(name: "vatomicptr_await_neq_acq", scope: !462, file: !462, line: 4343, type: !463, scopeLine: 4344, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2, retainedNodes: !106)
!462 = !DIFile(filename: "libvsync/vatomic/include/vsync/atomic/internal/fallback.h", directory: "/opt", checksumkind: CSK_MD5, checksum: "ff273838f95062d7181b3cf355a65f2b")
!463 = !DISubroutineType(types: !464)
!464 = !{!5, !465, !5}
!465 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !466, size: 32)
!466 = !DIDerivedType(tag: DW_TAG_const_type, baseType: !17)
!467 = !DILocalVariable(name: "a", arg: 1, scope: !461, file: !462, line: 4343, type: !465)
!468 = !DILocation(line: 4343, column: 46, scope: !461)
!469 = !DILocalVariable(name: "c", arg: 2, scope: !461, file: !462, line: 4343, type: !5)
!470 = !DILocation(line: 4343, column: 55, scope: !461)
!471 = !DILocalVariable(name: "cur", scope: !461, file: !462, line: 4345, type: !5)
!472 = !DILocation(line: 4345, column: 11, scope: !461)
!473 = !DILocation(line: 4346, column: 5, scope: !461)
!474 = !DILocation(line: 4347, column: 9, scope: !475)
!475 = distinct !DILexicalBlock(scope: !461, file: !462, line: 4346, column: 60)
!476 = !{i64 2148175006}
!477 = distinct !{!477, !473, !478, !133}
!478 = !DILocation(line: 4348, column: 5, scope: !461)
!479 = !DILocation(line: 4349, column: 12, scope: !461)
!480 = !DILocation(line: 4349, column: 5, scope: !461)
!481 = distinct !DISubprogram(name: "vatomicptr_read_acq", scope: !404, file: !404, line: 201, type: !482, scopeLine: 202, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2, retainedNodes: !106)
!482 = !DISubroutineType(types: !483)
!483 = !{!5, !465}
!484 = !DILocalVariable(name: "a", arg: 1, scope: !481, file: !404, line: 201, type: !465)
!485 = !DILocation(line: 201, column: 41, scope: !481)
!486 = !DILocalVariable(name: "val", scope: !481, file: !404, line: 203, type: !5)
!487 = !DILocation(line: 203, column: 11, scope: !481)
!488 = !DILocation(line: 208, column: 19, scope: !481)
!489 = !DILocation(line: 208, column: 22, scope: !481)
!490 = !DILocation(line: 204, column: 5, scope: !481)
!491 = !{i64 399733, i64 399762}
!492 = !DILocation(line: 210, column: 12, scope: !481)
!493 = !DILocation(line: 210, column: 5, scope: !481)
!494 = distinct !DISubprogram(name: "vatomicptr_read_rlx", scope: !404, file: !404, line: 219, type: !482, scopeLine: 220, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2, retainedNodes: !106)
!495 = !DILocalVariable(name: "a", arg: 1, scope: !494, file: !404, line: 219, type: !465)
!496 = !DILocation(line: 219, column: 41, scope: !494)
!497 = !DILocalVariable(name: "val", scope: !494, file: !404, line: 221, type: !5)
!498 = !DILocation(line: 221, column: 11, scope: !494)
!499 = !DILocation(line: 226, column: 19, scope: !494)
!500 = !DILocation(line: 226, column: 22, scope: !494)
!501 = !DILocation(line: 222, column: 5, scope: !494)
!502 = !{i64 400224, i64 400253}
!503 = !DILocation(line: 228, column: 12, scope: !494)
!504 = !DILocation(line: 228, column: 5, scope: !494)
!505 = distinct !DISubprogram(name: "vatomicptr_cmpxchg_rel", scope: !404, file: !404, line: 858, type: !506, scopeLine: 859, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2, retainedNodes: !106)
!506 = !DISubroutineType(types: !507)
!507 = !{!5, !407, !5, !5}
!508 = !DILocalVariable(name: "a", arg: 1, scope: !505, file: !404, line: 858, type: !407)
!509 = !DILocation(line: 858, column: 38, scope: !505)
!510 = !DILocalVariable(name: "e", arg: 2, scope: !505, file: !404, line: 858, type: !5)
!511 = !DILocation(line: 858, column: 47, scope: !505)
!512 = !DILocalVariable(name: "v", arg: 3, scope: !505, file: !404, line: 858, type: !5)
!513 = !DILocation(line: 858, column: 56, scope: !505)
!514 = !DILocalVariable(name: "old", scope: !505, file: !404, line: 860, type: !5)
!515 = !DILocation(line: 860, column: 11, scope: !505)
!516 = !DILocalVariable(name: "tmp", scope: !505, file: !404, line: 861, type: !28)
!517 = !DILocation(line: 861, column: 15, scope: !505)
!518 = !DILocation(line: 874, column: 22, scope: !505)
!519 = !DILocation(line: 874, column: 37, scope: !505)
!520 = !DILocation(line: 874, column: 49, scope: !505)
!521 = !DILocation(line: 874, column: 52, scope: !505)
!522 = !DILocation(line: 862, column: 5, scope: !505)
!523 = !{i64 418503, i64 418525, i64 418540, i64 418572, i64 418605, i64 418624, i64 418664, i64 418692, i64 418711, i64 418726}
!524 = !DILocation(line: 876, column: 12, scope: !505)
!525 = !DILocation(line: 876, column: 5, scope: !505)
!526 = distinct !DISubprogram(name: "vatomicptr_xchg_rlx", scope: !404, file: !404, line: 576, type: !433, scopeLine: 577, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2, retainedNodes: !106)
!527 = !DILocalVariable(name: "a", arg: 1, scope: !526, file: !404, line: 576, type: !407)
!528 = !DILocation(line: 576, column: 35, scope: !526)
!529 = !DILocalVariable(name: "v", arg: 2, scope: !526, file: !404, line: 576, type: !5)
!530 = !DILocation(line: 576, column: 44, scope: !526)
!531 = !DILocalVariable(name: "old", scope: !526, file: !404, line: 578, type: !5)
!532 = !DILocation(line: 578, column: 11, scope: !526)
!533 = !DILocalVariable(name: "tmp", scope: !526, file: !404, line: 579, type: !28)
!534 = !DILocation(line: 579, column: 15, scope: !526)
!535 = !DILocation(line: 589, column: 22, scope: !526)
!536 = !DILocation(line: 589, column: 34, scope: !526)
!537 = !DILocation(line: 589, column: 37, scope: !526)
!538 = !DILocation(line: 580, column: 5, scope: !526)
!539 = !{i64 410324, i64 410339, i64 410354, i64 410386, i64 410426, i64 410454, i64 410473}
!540 = !DILocation(line: 591, column: 12, scope: !526)
!541 = !DILocation(line: 591, column: 5, scope: !526)
!542 = !DILocation(line: 107, column: 20, scope: !71)
!543 = !DILocation(line: 107, column: 24, scope: !71)
!544 = !DILocation(line: 107, column: 29, scope: !71)
!545 = !DILocation(line: 107, column: 17, scope: !71)
!546 = !DILocation(line: 107, column: 5, scope: !71)
!547 = distinct !DISubprogram(name: "_cnalock_find_successor", scope: !13, file: !13, line: 118, type: !548, scopeLine: 119, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2, retainedNodes: !106)
!548 = !DISubroutineType(types: !549)
!549 = !{!11, !11, !28}
!550 = !DILocalVariable(name: "me", arg: 1, scope: !547, file: !13, line: 118, type: !11)
!551 = !DILocation(line: 118, column: 37, scope: !547)
!552 = !DILocalVariable(name: "numa_node", arg: 2, scope: !547, file: !13, line: 118, type: !28)
!553 = !DILocation(line: 118, column: 51, scope: !547)
!554 = !DILocalVariable(name: "next", scope: !547, file: !13, line: 120, type: !11)
!555 = !DILocation(line: 120, column: 17, scope: !547)
!556 = !DILocation(line: 120, column: 46, scope: !547)
!557 = !DILocation(line: 120, column: 50, scope: !547)
!558 = !DILocation(line: 120, column: 25, scope: !547)
!559 = !DILocalVariable(name: "my_node", scope: !547, file: !13, line: 121, type: !28)
!560 = !DILocation(line: 121, column: 15, scope: !547)
!561 = !DILocation(line: 121, column: 45, scope: !547)
!562 = !DILocation(line: 121, column: 49, scope: !547)
!563 = !DILocation(line: 121, column: 25, scope: !547)
!564 = !DILocation(line: 122, column: 9, scope: !565)
!565 = distinct !DILexicalBlock(scope: !547, file: !13, line: 122, column: 9)
!566 = !DILocation(line: 122, column: 17, scope: !565)
!567 = !DILocation(line: 122, column: 9, scope: !547)
!568 = !DILocation(line: 123, column: 19, scope: !569)
!569 = distinct !DILexicalBlock(scope: !565, file: !13, line: 122, column: 40)
!570 = !DILocation(line: 123, column: 17, scope: !569)
!571 = !DILocation(line: 124, column: 5, scope: !569)
!572 = !DILocalVariable(name: "sec_head", scope: !547, file: !13, line: 126, type: !11)
!573 = !DILocation(line: 126, column: 17, scope: !547)
!574 = !DILocation(line: 126, column: 28, scope: !547)
!575 = !DILocalVariable(name: "sec_tail", scope: !547, file: !13, line: 127, type: !11)
!576 = !DILocation(line: 127, column: 17, scope: !547)
!577 = !DILocation(line: 127, column: 28, scope: !547)
!578 = !DILocalVariable(name: "cur", scope: !547, file: !13, line: 129, type: !11)
!579 = !DILocation(line: 129, column: 17, scope: !547)
!580 = !DILocation(line: 132, column: 21, scope: !581)
!581 = distinct !DILexicalBlock(scope: !547, file: !13, line: 132, column: 5)
!582 = !DILocation(line: 132, column: 19, scope: !581)
!583 = !DILocation(line: 132, column: 10, scope: !581)
!584 = !DILocation(line: 132, column: 27, scope: !585)
!585 = distinct !DILexicalBlock(scope: !581, file: !13, line: 132, column: 5)
!586 = !DILocation(line: 132, column: 31, scope: !585)
!587 = !DILocation(line: 132, column: 54, scope: !585)
!588 = !DILocation(line: 132, column: 59, scope: !585)
!589 = !DILocation(line: 132, column: 34, scope: !585)
!590 = !DILocation(line: 132, column: 68, scope: !585)
!591 = !DILocation(line: 132, column: 65, scope: !585)
!592 = !DILocation(line: 0, scope: !585)
!593 = !DILocation(line: 132, column: 5, scope: !581)
!594 = !DILocation(line: 133, column: 66, scope: !595)
!595 = distinct !DILexicalBlock(scope: !585, file: !13, line: 133, column: 65)
!596 = !DILocation(line: 133, column: 21, scope: !585)
!597 = !DILocation(line: 133, column: 19, scope: !585)
!598 = !DILocation(line: 133, column: 53, scope: !585)
!599 = !DILocation(line: 133, column: 58, scope: !585)
!600 = !DILocation(line: 133, column: 32, scope: !585)
!601 = !DILocation(line: 133, column: 30, scope: !585)
!602 = !DILocation(line: 132, column: 5, scope: !585)
!603 = distinct !{!603, !593, !604, !133}
!604 = !DILocation(line: 133, column: 66, scope: !581)
!605 = !DILocation(line: 135, column: 10, scope: !606)
!606 = distinct !DILexicalBlock(scope: !547, file: !13, line: 135, column: 9)
!607 = !DILocation(line: 135, column: 9, scope: !547)
!608 = !DILocation(line: 136, column: 9, scope: !609)
!609 = distinct !DILexicalBlock(scope: !606, file: !13, line: 135, column: 15)
!610 = !DILocation(line: 139, column: 9, scope: !611)
!611 = distinct !DILexicalBlock(scope: !547, file: !13, line: 139, column: 9)
!612 = !DILocation(line: 139, column: 16, scope: !611)
!613 = !DILocation(line: 139, column: 13, scope: !611)
!614 = !DILocation(line: 139, column: 9, scope: !547)
!615 = !DILocation(line: 140, column: 16, scope: !616)
!616 = distinct !DILexicalBlock(scope: !611, file: !13, line: 139, column: 22)
!617 = !DILocation(line: 140, column: 9, scope: !616)
!618 = !DILocalVariable(name: "spin", scope: !547, file: !13, line: 143, type: !11)
!619 = !DILocation(line: 143, column: 17, scope: !547)
!620 = !DILocation(line: 143, column: 45, scope: !547)
!621 = !DILocation(line: 143, column: 49, scope: !547)
!622 = !DILocation(line: 143, column: 24, scope: !547)
!623 = !DILocation(line: 145, column: 9, scope: !624)
!624 = distinct !DILexicalBlock(scope: !547, file: !13, line: 145, column: 9)
!625 = !DILocation(line: 145, column: 14, scope: !624)
!626 = !DILocation(line: 145, column: 9, scope: !547)
!627 = !DILocalVariable(name: "origSecHead", scope: !628, file: !13, line: 151, type: !11)
!628 = distinct !DILexicalBlock(scope: !624, file: !13, line: 145, column: 33)
!629 = !DILocation(line: 151, column: 21, scope: !628)
!630 = !DILocation(line: 151, column: 56, scope: !628)
!631 = !DILocation(line: 151, column: 62, scope: !628)
!632 = !DILocation(line: 151, column: 68, scope: !628)
!633 = !DILocation(line: 151, column: 35, scope: !628)
!634 = !DILocation(line: 152, column: 35, scope: !628)
!635 = !DILocation(line: 152, column: 33, scope: !628)
!636 = !DILocation(line: 153, column: 5, scope: !628)
!637 = !DILocation(line: 155, column: 27, scope: !547)
!638 = !DILocation(line: 155, column: 37, scope: !547)
!639 = !DILocation(line: 155, column: 43, scope: !547)
!640 = !DILocation(line: 155, column: 5, scope: !547)
!641 = !DILocation(line: 156, column: 27, scope: !547)
!642 = !DILocation(line: 156, column: 31, scope: !547)
!643 = !DILocation(line: 156, column: 37, scope: !547)
!644 = !DILocation(line: 156, column: 5, scope: !547)
!645 = !DILocation(line: 158, column: 12, scope: !547)
!646 = !DILocation(line: 158, column: 5, scope: !547)
!647 = !DILocation(line: 159, column: 1, scope: !547)
!648 = distinct !DISubprogram(name: "vatomic32_read_rlx", scope: !404, file: !404, line: 111, type: !649, scopeLine: 112, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2, retainedNodes: !106)
!649 = !DISubroutineType(types: !650)
!650 = !{!28, !651}
!651 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !652, size: 32)
!652 = !DIDerivedType(tag: DW_TAG_const_type, baseType: !24)
!653 = !DILocalVariable(name: "a", arg: 1, scope: !648, file: !404, line: 111, type: !651)
!654 = !DILocation(line: 111, column: 39, scope: !648)
!655 = !DILocalVariable(name: "val", scope: !648, file: !404, line: 113, type: !28)
!656 = !DILocation(line: 113, column: 15, scope: !648)
!657 = !DILocation(line: 118, column: 19, scope: !648)
!658 = !DILocation(line: 118, column: 22, scope: !648)
!659 = !DILocation(line: 114, column: 5, scope: !648)
!660 = !{i64 397309, i64 397338}
!661 = !DILocation(line: 120, column: 12, scope: !648)
!662 = !DILocation(line: 120, column: 5, scope: !648)
