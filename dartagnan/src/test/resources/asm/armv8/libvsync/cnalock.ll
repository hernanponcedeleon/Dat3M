; ModuleID = '/opt/libvsync/test/spinlock/cnalock.c'
source_filename = "/opt/libvsync/test/spinlock/cnalock.c"
target datalayout = "e-m:e-i8:8:32-i16:16:32-i64:64-i128:128-n32:64-S128-Fn32"
target triple = "aarch64-unknown-linux-gnu"

%struct.cnalock_s = type { %struct.vatomicptr_s }
%struct.vatomicptr_s = type { ptr }
%struct.cna_node_s = type { %struct.vatomicptr_s, %struct.vatomicptr_s, %struct.vatomic32_s, [108 x i8] }
%struct.vatomic32_s = type { i32 }

@g_cs_x = internal global i32 0, align 4, !dbg !0
@g_cs_y = internal global i32 0, align 4, !dbg !68
@.str = private unnamed_addr constant [17 x i8] c"g_cs_x == g_cs_y\00", align 1, !dbg !35
@.str.1 = private unnamed_addr constant [51 x i8] c"/opt/libvsync/test/include/test/boilerplate/lock.h\00", align 1, !dbg !42
@__PRETTY_FUNCTION__.check = private unnamed_addr constant [17 x i8] c"void check(void)\00", align 1, !dbg !47
@.str.2 = private unnamed_addr constant [22 x i8] c"g_cs_x == (5 + 0 + 0)\00", align 1, !dbg !51
@lock = dso_local global %struct.cnalock_s zeroinitializer, align 8, !dbg !56
@nodes = dso_local global [5 x %struct.cna_node_s] zeroinitializer, align 128, !dbg !63
@_cnalock_keep_lock_local.cnt = internal global i32 0, align 4, !dbg !70

; Function Attrs: noinline nounwind optnone uwtable
define dso_local void @init() #0 !dbg !83 {
  ret void, !dbg !86
}

; Function Attrs: noinline nounwind optnone uwtable
define dso_local void @fini() #0 !dbg !87 {
  ret void, !dbg !88
}

; Function Attrs: noinline nounwind optnone uwtable
define dso_local void @cs() #0 !dbg !89 {
  %1 = load i32, ptr @g_cs_x, align 4, !dbg !90
  %2 = add i32 %1, 1, !dbg !90
  store i32 %2, ptr @g_cs_x, align 4, !dbg !90
  %3 = load i32, ptr @g_cs_y, align 4, !dbg !91
  %4 = add i32 %3, 1, !dbg !91
  store i32 %4, ptr @g_cs_y, align 4, !dbg !91
  ret void, !dbg !92
}

; Function Attrs: noinline nounwind optnone uwtable
define dso_local void @check() #0 !dbg !93 {
  %1 = load i32, ptr @g_cs_x, align 4, !dbg !94
  %2 = load i32, ptr @g_cs_y, align 4, !dbg !94
  %3 = icmp eq i32 %1, %2, !dbg !94
  br i1 %3, label %4, label %5, !dbg !97

4:                                                ; preds = %0
  br label %6, !dbg !97

5:                                                ; preds = %0
  call void @__assert_fail(ptr noundef @.str, ptr noundef @.str.1, i32 noundef 117, ptr noundef @__PRETTY_FUNCTION__.check) #4, !dbg !94
  unreachable, !dbg !94

6:                                                ; preds = %4
  %7 = load i32, ptr @g_cs_x, align 4, !dbg !98
  %8 = icmp eq i32 %7, 5, !dbg !98
  br i1 %8, label %9, label %10, !dbg !101

9:                                                ; preds = %6
  br label %11, !dbg !101

10:                                               ; preds = %6
  call void @__assert_fail(ptr noundef @.str.2, ptr noundef @.str.1, i32 noundef 118, ptr noundef @__PRETTY_FUNCTION__.check) #4, !dbg !98
  unreachable, !dbg !98

11:                                               ; preds = %9
  ret void, !dbg !102
}

; Function Attrs: cold noreturn nounwind
declare void @__assert_fail(ptr noundef, ptr noundef, i32 noundef, ptr noundef) #1

; Function Attrs: noinline nounwind optnone uwtable
define dso_local i32 @main() #0 !dbg !103 {
  %1 = alloca i32, align 4
  %2 = alloca [5 x i64], align 8
  %3 = alloca i64, align 8
  %4 = alloca i64, align 8
  store i32 0, ptr %1, align 4
    #dbg_declare(ptr %2, !108, !DIExpression(), !112)
  call void @init(), !dbg !113
    #dbg_declare(ptr %3, !114, !DIExpression(), !116)
  store i64 0, ptr %3, align 8, !dbg !116
  br label %5, !dbg !117

5:                                                ; preds = %14, %0
  %6 = load i64, ptr %3, align 8, !dbg !118
  %7 = icmp ult i64 %6, 5, !dbg !120
  br i1 %7, label %8, label %17, !dbg !121

8:                                                ; preds = %5
  %9 = load i64, ptr %3, align 8, !dbg !122
  %10 = getelementptr inbounds [5 x i64], ptr %2, i64 0, i64 %9, !dbg !124
  %11 = load i64, ptr %3, align 8, !dbg !125
  %12 = inttoptr i64 %11 to ptr, !dbg !126
  %13 = call i32 @pthread_create(ptr noundef %10, ptr noundef null, ptr noundef @run, ptr noundef %12) #5, !dbg !127
  br label %14, !dbg !128

14:                                               ; preds = %8
  %15 = load i64, ptr %3, align 8, !dbg !129
  %16 = add i64 %15, 1, !dbg !129
  store i64 %16, ptr %3, align 8, !dbg !129
  br label %5, !dbg !130, !llvm.loop !131

17:                                               ; preds = %5
  call void @post(), !dbg !134
    #dbg_declare(ptr %4, !135, !DIExpression(), !137)
  store i64 0, ptr %4, align 8, !dbg !137
  br label %18, !dbg !138

18:                                               ; preds = %26, %17
  %19 = load i64, ptr %4, align 8, !dbg !139
  %20 = icmp ult i64 %19, 5, !dbg !141
  br i1 %20, label %21, label %29, !dbg !142

21:                                               ; preds = %18
  %22 = load i64, ptr %4, align 8, !dbg !143
  %23 = getelementptr inbounds [5 x i64], ptr %2, i64 0, i64 %22, !dbg !145
  %24 = load i64, ptr %23, align 8, !dbg !145
  %25 = call i32 @pthread_join(i64 noundef %24, ptr noundef null), !dbg !146
  br label %26, !dbg !147

26:                                               ; preds = %21
  %27 = load i64, ptr %4, align 8, !dbg !148
  %28 = add i64 %27, 1, !dbg !148
  store i64 %28, ptr %4, align 8, !dbg !148
  br label %18, !dbg !149, !llvm.loop !150

29:                                               ; preds = %18
  call void @check(), !dbg !152
  call void @fini(), !dbg !153
  ret i32 0, !dbg !154
}

; Function Attrs: nounwind
declare i32 @pthread_create(ptr noundef, ptr noundef, ptr noundef, ptr noundef) #2

; Function Attrs: noinline nounwind optnone uwtable
define internal ptr @run(ptr noundef %0) #0 !dbg !155 {
  %2 = alloca ptr, align 8
  %3 = alloca i32, align 4
  %4 = alloca i32, align 4
  %5 = alloca i32, align 4
  %6 = alloca i32, align 4
  store ptr %0, ptr %2, align 8
    #dbg_declare(ptr %2, !158, !DIExpression(), !159)
    #dbg_declare(ptr %3, !160, !DIExpression(), !161)
  %7 = load ptr, ptr %2, align 8, !dbg !162
  %8 = ptrtoint ptr %7 to i64, !dbg !163
  %9 = trunc i64 %8 to i32, !dbg !163
  store i32 %9, ptr %3, align 4, !dbg !161
    #dbg_declare(ptr %4, !164, !DIExpression(), !166)
  store i32 0, ptr %4, align 4, !dbg !166
  br label %10, !dbg !167

10:                                               ; preds = %65, %1
  %11 = load i32, ptr %4, align 4, !dbg !168
  %12 = icmp eq i32 %11, 0, !dbg !170
  br i1 %12, label %22, label %13, !dbg !171

13:                                               ; preds = %10
  %14 = load i32, ptr %4, align 4, !dbg !172
  %15 = icmp eq i32 %14, 1, !dbg !172
  br i1 %15, label %16, label %20, !dbg !172

16:                                               ; preds = %13
  %17 = load i32, ptr %3, align 4, !dbg !172
  %18 = add i32 %17, 1, !dbg !172
  %19 = icmp ult i32 %18, 1, !dbg !172
  br label %20

20:                                               ; preds = %16, %13
  %21 = phi i1 [ false, %13 ], [ %19, %16 ], !dbg !173
  br label %22, !dbg !171

22:                                               ; preds = %20, %10
  %23 = phi i1 [ true, %10 ], [ %21, %20 ]
  br i1 %23, label %24, label %68, !dbg !174

24:                                               ; preds = %22
    #dbg_declare(ptr %5, !175, !DIExpression(), !178)
  store i32 0, ptr %5, align 4, !dbg !178
  br label %25, !dbg !179

25:                                               ; preds = %41, %24
  %26 = load i32, ptr %5, align 4, !dbg !180
  %27 = icmp eq i32 %26, 0, !dbg !182
  br i1 %27, label %37, label %28, !dbg !183

28:                                               ; preds = %25
  %29 = load i32, ptr %5, align 4, !dbg !184
  %30 = icmp eq i32 %29, 1, !dbg !184
  br i1 %30, label %31, label %35, !dbg !184

31:                                               ; preds = %28
  %32 = load i32, ptr %3, align 4, !dbg !184
  %33 = add i32 %32, 1, !dbg !184
  %34 = icmp ult i32 %33, 1, !dbg !184
  br label %35

35:                                               ; preds = %31, %28
  %36 = phi i1 [ false, %28 ], [ %34, %31 ], !dbg !185
  br label %37, !dbg !183

37:                                               ; preds = %35, %25
  %38 = phi i1 [ true, %25 ], [ %36, %35 ]
  br i1 %38, label %39, label %44, !dbg !186

39:                                               ; preds = %37
  %40 = load i32, ptr %3, align 4, !dbg !187
  call void @acquire(i32 noundef %40), !dbg !189
  call void @cs(), !dbg !190
  br label %41, !dbg !191

41:                                               ; preds = %39
  %42 = load i32, ptr %5, align 4, !dbg !192
  %43 = add nsw i32 %42, 1, !dbg !192
  store i32 %43, ptr %5, align 4, !dbg !192
  br label %25, !dbg !193, !llvm.loop !194

44:                                               ; preds = %37
    #dbg_declare(ptr %6, !196, !DIExpression(), !198)
  store i32 0, ptr %6, align 4, !dbg !198
  br label %45, !dbg !199

45:                                               ; preds = %61, %44
  %46 = load i32, ptr %6, align 4, !dbg !200
  %47 = icmp eq i32 %46, 0, !dbg !202
  br i1 %47, label %57, label %48, !dbg !203

48:                                               ; preds = %45
  %49 = load i32, ptr %6, align 4, !dbg !204
  %50 = icmp eq i32 %49, 1, !dbg !204
  br i1 %50, label %51, label %55, !dbg !204

51:                                               ; preds = %48
  %52 = load i32, ptr %3, align 4, !dbg !204
  %53 = add i32 %52, 1, !dbg !204
  %54 = icmp ult i32 %53, 1, !dbg !204
  br label %55

55:                                               ; preds = %51, %48
  %56 = phi i1 [ false, %48 ], [ %54, %51 ], !dbg !205
  br label %57, !dbg !203

57:                                               ; preds = %55, %45
  %58 = phi i1 [ true, %45 ], [ %56, %55 ]
  br i1 %58, label %59, label %64, !dbg !206

59:                                               ; preds = %57
  %60 = load i32, ptr %3, align 4, !dbg !207
  call void @release(i32 noundef %60), !dbg !209
  br label %61, !dbg !210

61:                                               ; preds = %59
  %62 = load i32, ptr %6, align 4, !dbg !211
  %63 = add nsw i32 %62, 1, !dbg !211
  store i32 %63, ptr %6, align 4, !dbg !211
  br label %45, !dbg !212, !llvm.loop !213

64:                                               ; preds = %57
  br label %65, !dbg !215

65:                                               ; preds = %64
  %66 = load i32, ptr %4, align 4, !dbg !216
  %67 = add nsw i32 %66, 1, !dbg !216
  store i32 %67, ptr %4, align 4, !dbg !216
  br label %10, !dbg !217, !llvm.loop !218

68:                                               ; preds = %22
  ret ptr null, !dbg !220
}

; Function Attrs: noinline nounwind optnone uwtable
define dso_local void @post() #0 !dbg !221 {
  ret void, !dbg !222
}

declare i32 @pthread_join(i64 noundef, ptr noundef) #3

; Function Attrs: noinline nounwind optnone uwtable
define dso_local void @acquire(i32 noundef %0) #0 !dbg !223 {
  %2 = alloca i32, align 4
  store i32 %0, ptr %2, align 4
    #dbg_declare(ptr %2, !226, !DIExpression(), !227)
  %3 = load i32, ptr %2, align 4, !dbg !228
  %4 = zext i32 %3 to i64, !dbg !229
  %5 = getelementptr inbounds [5 x %struct.cna_node_s], ptr @nodes, i64 0, i64 %4, !dbg !229
  %6 = load i32, ptr %2, align 4, !dbg !230
  %7 = icmp ult i32 %6, 2, !dbg !230
  %8 = zext i1 %7 to i32, !dbg !230
  call void @cnalock_acquire(ptr noundef @lock, ptr noundef %5, i32 noundef %8), !dbg !231
  ret void, !dbg !232
}

; Function Attrs: noinline nounwind optnone uwtable
define internal void @cnalock_acquire(ptr noundef %0, ptr noundef %1, i32 noundef %2) #0 !dbg !233 {
  %4 = alloca ptr, align 8
  %5 = alloca ptr, align 8
  %6 = alloca i32, align 4
  %7 = alloca ptr, align 8
  store ptr %0, ptr %4, align 8
    #dbg_declare(ptr %4, !237, !DIExpression(), !238)
  store ptr %1, ptr %5, align 8
    #dbg_declare(ptr %5, !239, !DIExpression(), !240)
  store i32 %2, ptr %6, align 4
    #dbg_declare(ptr %6, !241, !DIExpression(), !242)
  %8 = load ptr, ptr %5, align 8, !dbg !243
  %9 = getelementptr inbounds %struct.cna_node_s, ptr %8, i32 0, i32 0, !dbg !244
  call void @vatomicptr_write_rlx(ptr noundef %9, ptr noundef null), !dbg !245
  %10 = load ptr, ptr %5, align 8, !dbg !246
  %11 = getelementptr inbounds %struct.cna_node_s, ptr %10, i32 0, i32 1, !dbg !247
  call void @vatomicptr_write_rlx(ptr noundef %11, ptr noundef null), !dbg !248
  %12 = load ptr, ptr %5, align 8, !dbg !249
  %13 = getelementptr inbounds %struct.cna_node_s, ptr %12, i32 0, i32 2, !dbg !250
  call void @vatomic32_write_rlx(ptr noundef %13, i32 noundef -1), !dbg !251
    #dbg_declare(ptr %7, !252, !DIExpression(), !253)
  %14 = load ptr, ptr %4, align 8, !dbg !254
  %15 = getelementptr inbounds %struct.cnalock_s, ptr %14, i32 0, i32 0, !dbg !255
  %16 = load ptr, ptr %5, align 8, !dbg !256
  %17 = call ptr @vatomicptr_xchg(ptr noundef %15, ptr noundef %16), !dbg !257
  store ptr %17, ptr %7, align 8, !dbg !253
  %18 = load ptr, ptr %7, align 8, !dbg !258
  %19 = icmp ne ptr %18, null, !dbg !258
  br i1 %19, label %23, label %20, !dbg !260

20:                                               ; preds = %3
  %21 = load ptr, ptr %5, align 8, !dbg !261
  %22 = getelementptr inbounds %struct.cna_node_s, ptr %21, i32 0, i32 0, !dbg !263
  call void @vatomicptr_write_rlx(ptr noundef %22, ptr noundef inttoptr (i64 1 to ptr)), !dbg !264
  br label %33, !dbg !265

23:                                               ; preds = %3
  %24 = load ptr, ptr %5, align 8, !dbg !266
  %25 = getelementptr inbounds %struct.cna_node_s, ptr %24, i32 0, i32 2, !dbg !267
  %26 = load i32, ptr %6, align 4, !dbg !268
  call void @vatomic32_write_rlx(ptr noundef %25, i32 noundef %26), !dbg !269
  %27 = load ptr, ptr %7, align 8, !dbg !270
  %28 = getelementptr inbounds %struct.cna_node_s, ptr %27, i32 0, i32 1, !dbg !271
  %29 = load ptr, ptr %5, align 8, !dbg !272
  call void @vatomicptr_write_rel(ptr noundef %28, ptr noundef %29), !dbg !273
  %30 = load ptr, ptr %5, align 8, !dbg !274
  %31 = getelementptr inbounds %struct.cna_node_s, ptr %30, i32 0, i32 0, !dbg !275
  %32 = call ptr @vatomicptr_await_neq_acq(ptr noundef %31, ptr noundef null), !dbg !276
  br label %33, !dbg !277

33:                                               ; preds = %23, %20
  ret void, !dbg !277
}

; Function Attrs: noinline nounwind optnone uwtable
define dso_local void @release(i32 noundef %0) #0 !dbg !278 {
  %2 = alloca i32, align 4
  store i32 %0, ptr %2, align 4
    #dbg_declare(ptr %2, !279, !DIExpression(), !280)
  %3 = load i32, ptr %2, align 4, !dbg !281
  %4 = zext i32 %3 to i64, !dbg !282
  %5 = getelementptr inbounds [5 x %struct.cna_node_s], ptr @nodes, i64 0, i64 %4, !dbg !282
  %6 = load i32, ptr %2, align 4, !dbg !283
  %7 = icmp ult i32 %6, 2, !dbg !283
  %8 = zext i1 %7 to i32, !dbg !283
  call void @cnalock_release(ptr noundef @lock, ptr noundef %5, i32 noundef %8), !dbg !284
  ret void, !dbg !285
}

; Function Attrs: noinline nounwind optnone uwtable
define internal void @cnalock_release(ptr noundef %0, ptr noundef %1, i32 noundef %2) #0 !dbg !286 {
  %4 = alloca ptr, align 8
  %5 = alloca ptr, align 8
  %6 = alloca i32, align 4
  %7 = alloca ptr, align 8
  %8 = alloca ptr, align 8
  %9 = alloca ptr, align 8
  %10 = alloca ptr, align 8
  %11 = alloca ptr, align 8
  %12 = alloca ptr, align 8
  %13 = alloca i32, align 4
  store ptr %0, ptr %4, align 8
    #dbg_declare(ptr %4, !287, !DIExpression(), !288)
  store ptr %1, ptr %5, align 8
    #dbg_declare(ptr %5, !289, !DIExpression(), !290)
  store i32 %2, ptr %6, align 4
    #dbg_declare(ptr %6, !291, !DIExpression(), !292)
    #dbg_declare(ptr %7, !293, !DIExpression(), !294)
  %14 = load ptr, ptr %5, align 8, !dbg !295
  %15 = getelementptr inbounds %struct.cna_node_s, ptr %14, i32 0, i32 1, !dbg !296
  %16 = call ptr @vatomicptr_read_acq(ptr noundef %15), !dbg !297
  store ptr %16, ptr %7, align 8, !dbg !294
    #dbg_declare(ptr %8, !298, !DIExpression(), !299)
  %17 = load ptr, ptr %5, align 8, !dbg !300
  %18 = getelementptr inbounds %struct.cna_node_s, ptr %17, i32 0, i32 0, !dbg !301
  %19 = call ptr @vatomicptr_read_rlx(ptr noundef %18), !dbg !302
  store ptr %19, ptr %8, align 8, !dbg !299
  %20 = load ptr, ptr %7, align 8, !dbg !303
  %21 = icmp ne ptr %20, null, !dbg !303
  br i1 %21, label %57, label %22, !dbg !305

22:                                               ; preds = %3
  %23 = load ptr, ptr %8, align 8, !dbg !306
  %24 = icmp eq ptr %23, inttoptr (i64 1 to ptr), !dbg !309
  br i1 %24, label %25, label %34, !dbg !310

25:                                               ; preds = %22
  %26 = load ptr, ptr %4, align 8, !dbg !311
  %27 = getelementptr inbounds %struct.cnalock_s, ptr %26, i32 0, i32 0, !dbg !314
  %28 = load ptr, ptr %5, align 8, !dbg !315
  %29 = call ptr @vatomicptr_cmpxchg_rel(ptr noundef %27, ptr noundef %28, ptr noundef null), !dbg !316
  %30 = load ptr, ptr %5, align 8, !dbg !317
  %31 = icmp eq ptr %29, %30, !dbg !318
  br i1 %31, label %32, label %33, !dbg !319

32:                                               ; preds = %25
  br label %91, !dbg !320

33:                                               ; preds = %25
  br label %53, !dbg !322

34:                                               ; preds = %22
    #dbg_declare(ptr %9, !323, !DIExpression(), !325)
  %35 = load ptr, ptr %8, align 8, !dbg !326
  store ptr %35, ptr %9, align 8, !dbg !325
    #dbg_declare(ptr %10, !327, !DIExpression(), !328)
  %36 = load ptr, ptr %9, align 8, !dbg !329
  %37 = getelementptr inbounds %struct.cna_node_s, ptr %36, i32 0, i32 1, !dbg !330
  %38 = call ptr @vatomicptr_xchg_rlx(ptr noundef %37, ptr noundef null), !dbg !331
  store ptr %38, ptr %10, align 8, !dbg !328
  %39 = load ptr, ptr %4, align 8, !dbg !332
  %40 = getelementptr inbounds %struct.cnalock_s, ptr %39, i32 0, i32 0, !dbg !334
  %41 = load ptr, ptr %5, align 8, !dbg !335
  %42 = load ptr, ptr %9, align 8, !dbg !336
  %43 = call ptr @vatomicptr_cmpxchg_rel(ptr noundef %40, ptr noundef %41, ptr noundef %42), !dbg !337
  %44 = load ptr, ptr %5, align 8, !dbg !338
  %45 = icmp eq ptr %43, %44, !dbg !339
  br i1 %45, label %46, label %49, !dbg !340

46:                                               ; preds = %34
  %47 = load ptr, ptr %10, align 8, !dbg !341
  %48 = getelementptr inbounds %struct.cna_node_s, ptr %47, i32 0, i32 0, !dbg !343
  call void @vatomicptr_write_rel(ptr noundef %48, ptr noundef inttoptr (i64 1 to ptr)), !dbg !344
  br label %91, !dbg !345

49:                                               ; preds = %34
  %50 = load ptr, ptr %9, align 8, !dbg !346
  %51 = getelementptr inbounds %struct.cna_node_s, ptr %50, i32 0, i32 1, !dbg !347
  %52 = load ptr, ptr %10, align 8, !dbg !348
  call void @vatomicptr_write_rlx(ptr noundef %51, ptr noundef %52), !dbg !349
  br label %53

53:                                               ; preds = %49, %33
  %54 = load ptr, ptr %5, align 8, !dbg !350
  %55 = getelementptr inbounds %struct.cna_node_s, ptr %54, i32 0, i32 1, !dbg !351
  %56 = call ptr @vatomicptr_await_neq_acq(ptr noundef %55, ptr noundef null), !dbg !352
  store ptr %56, ptr %7, align 8, !dbg !353
  br label %57, !dbg !354

57:                                               ; preds = %53, %3
    #dbg_declare(ptr %11, !355, !DIExpression(), !356)
  store ptr null, ptr %11, align 8, !dbg !356
    #dbg_declare(ptr %12, !357, !DIExpression(), !358)
  store ptr inttoptr (i64 1 to ptr), ptr %12, align 8, !dbg !358
    #dbg_declare(ptr %13, !359, !DIExpression(), !360)
  %58 = call i32 @_cnalock_keep_lock_local(), !dbg !361
  store i32 %58, ptr %13, align 4, !dbg !360
  %59 = load i32, ptr %13, align 4, !dbg !362
  %60 = icmp ne i32 %59, 0, !dbg !362
  br i1 %60, label %61, label %68, !dbg !364

61:                                               ; preds = %57
  %62 = load ptr, ptr %5, align 8, !dbg !365
  %63 = load i32, ptr %6, align 4, !dbg !367
  %64 = call ptr @_cnalock_find_successor(ptr noundef %62, i32 noundef %63), !dbg !368
  store ptr %64, ptr %11, align 8, !dbg !369
  %65 = load ptr, ptr %5, align 8, !dbg !370
  %66 = getelementptr inbounds %struct.cna_node_s, ptr %65, i32 0, i32 0, !dbg !371
  %67 = call ptr @vatomicptr_read_rlx(ptr noundef %66), !dbg !372
  store ptr %67, ptr %8, align 8, !dbg !373
  br label %68, !dbg !374

68:                                               ; preds = %61, %57
  %69 = load i32, ptr %13, align 4, !dbg !375
  %70 = icmp ne i32 %69, 0, !dbg !375
  br i1 %70, label %71, label %76, !dbg !377

71:                                               ; preds = %68
  %72 = load ptr, ptr %11, align 8, !dbg !378
  %73 = icmp ne ptr %72, null, !dbg !378
  br i1 %73, label %74, label %76, !dbg !379

74:                                               ; preds = %71
  %75 = load ptr, ptr %8, align 8, !dbg !380
  store ptr %75, ptr %12, align 8, !dbg !382
  br label %87, !dbg !383

76:                                               ; preds = %71, %68
  %77 = load ptr, ptr %8, align 8, !dbg !384
  %78 = icmp ugt ptr %77, inttoptr (i64 1 to ptr), !dbg !386
  br i1 %78, label %79, label %84, !dbg !387

79:                                               ; preds = %76
  %80 = load ptr, ptr %8, align 8, !dbg !388
  %81 = getelementptr inbounds %struct.cna_node_s, ptr %80, i32 0, i32 1, !dbg !390
  %82 = load ptr, ptr %7, align 8, !dbg !391
  %83 = call ptr @vatomicptr_xchg_rlx(ptr noundef %81, ptr noundef %82), !dbg !392
  store ptr %83, ptr %11, align 8, !dbg !393
  br label %86, !dbg !394

84:                                               ; preds = %76
  %85 = load ptr, ptr %7, align 8, !dbg !395
  store ptr %85, ptr %11, align 8, !dbg !397
  br label %86

86:                                               ; preds = %84, %79
  br label %87

87:                                               ; preds = %86, %74
  %88 = load ptr, ptr %11, align 8, !dbg !398
  %89 = getelementptr inbounds %struct.cna_node_s, ptr %88, i32 0, i32 0, !dbg !399
  %90 = load ptr, ptr %12, align 8, !dbg !400
  call void @vatomicptr_write_rel(ptr noundef %89, ptr noundef %90), !dbg !401
  br label %91, !dbg !402

91:                                               ; preds = %87, %46, %32
  ret void, !dbg !402
}

; Function Attrs: noinline nounwind optnone uwtable
define internal void @vatomicptr_write_rlx(ptr noundef %0, ptr noundef %1) #0 !dbg !403 {
  %3 = alloca ptr, align 8
  %4 = alloca ptr, align 8
  store ptr %0, ptr %3, align 8
    #dbg_declare(ptr %3, !408, !DIExpression(), !409)
  store ptr %1, ptr %4, align 8
    #dbg_declare(ptr %4, !410, !DIExpression(), !411)
  %5 = load ptr, ptr %4, align 8, !dbg !412
  %6 = load ptr, ptr %3, align 8, !dbg !413
  %7 = getelementptr inbounds %struct.vatomicptr_s, ptr %6, i32 0, i32 0, !dbg !414
  call void asm sideeffect "str ${0:x}, $1", "r,*Q,~{memory}"(ptr %5, ptr elementtype(ptr) %7) #5, !dbg !415, !srcloc !416
  ret void, !dbg !417
}

; Function Attrs: noinline nounwind optnone uwtable
define internal void @vatomic32_write_rlx(ptr noundef %0, i32 noundef %1) #0 !dbg !418 {
  %3 = alloca ptr, align 8
  %4 = alloca i32, align 4
  store ptr %0, ptr %3, align 8
    #dbg_declare(ptr %3, !422, !DIExpression(), !423)
  store i32 %1, ptr %4, align 4
    #dbg_declare(ptr %4, !424, !DIExpression(), !425)
  %5 = load i32, ptr %4, align 4, !dbg !426
  %6 = load ptr, ptr %3, align 8, !dbg !427
  %7 = getelementptr inbounds %struct.vatomic32_s, ptr %6, i32 0, i32 0, !dbg !428
  call void asm sideeffect "str ${0:w}, $1", "r,*Q,~{memory}"(i32 %5, ptr elementtype(i32) %7) #5, !dbg !429, !srcloc !430
  ret void, !dbg !431
}

; Function Attrs: noinline nounwind optnone uwtable
define internal ptr @vatomicptr_xchg(ptr noundef %0, ptr noundef %1) #0 !dbg !432 {
  %3 = alloca ptr, align 8
  %4 = alloca ptr, align 8
  %5 = alloca ptr, align 8
  %6 = alloca i32, align 4
  store ptr %0, ptr %3, align 8
    #dbg_declare(ptr %3, !436, !DIExpression(), !437)
  store ptr %1, ptr %4, align 8
    #dbg_declare(ptr %4, !438, !DIExpression(), !439)
    #dbg_declare(ptr %5, !440, !DIExpression(), !441)
    #dbg_declare(ptr %6, !442, !DIExpression(), !443)
  %7 = load ptr, ptr %4, align 8, !dbg !444
  %8 = load ptr, ptr %3, align 8, !dbg !445
  %9 = getelementptr inbounds %struct.vatomicptr_s, ptr %8, i32 0, i32 0, !dbg !446
  %10 = call { ptr, i32 } asm sideeffect "prfm pstl1strm, $3\0A1:\0Aldaxr ${0:x}, $3\0Astlxr  ${1:w}, ${2:x}, $3\0Acbnz ${1:w}, 1b\0A", "=&r,=&r,r,*Q,~{memory}"(ptr %7, ptr elementtype(ptr) %9) #5, !dbg !447, !srcloc !448
  %11 = extractvalue { ptr, i32 } %10, 0, !dbg !447
  %12 = extractvalue { ptr, i32 } %10, 1, !dbg !447
  store ptr %11, ptr %5, align 8, !dbg !447
  store i32 %12, ptr %6, align 4, !dbg !447
  %13 = load ptr, ptr %5, align 8, !dbg !449
  ret ptr %13, !dbg !450
}

; Function Attrs: noinline nounwind optnone uwtable
define internal void @vatomicptr_write_rel(ptr noundef %0, ptr noundef %1) #0 !dbg !451 {
  %3 = alloca ptr, align 8
  %4 = alloca ptr, align 8
  store ptr %0, ptr %3, align 8
    #dbg_declare(ptr %3, !452, !DIExpression(), !453)
  store ptr %1, ptr %4, align 8
    #dbg_declare(ptr %4, !454, !DIExpression(), !455)
  %5 = load ptr, ptr %4, align 8, !dbg !456
  %6 = load ptr, ptr %3, align 8, !dbg !457
  %7 = getelementptr inbounds %struct.vatomicptr_s, ptr %6, i32 0, i32 0, !dbg !458
  call void asm sideeffect "stlr ${0:x}, $1", "r,*Q,~{memory}"(ptr %5, ptr elementtype(ptr) %7) #5, !dbg !459, !srcloc !460
  ret void, !dbg !461
}

; Function Attrs: noinline nounwind optnone uwtable
define internal ptr @vatomicptr_await_neq_acq(ptr noundef %0, ptr noundef %1) #0 !dbg !462 {
  %3 = alloca ptr, align 8
  %4 = alloca ptr, align 8
  %5 = alloca ptr, align 8
  store ptr %0, ptr %3, align 8
    #dbg_declare(ptr %3, !467, !DIExpression(), !468)
  store ptr %1, ptr %4, align 8
    #dbg_declare(ptr %4, !469, !DIExpression(), !470)
    #dbg_declare(ptr %5, !471, !DIExpression(), !472)
  %6 = load ptr, ptr %4, align 8, !dbg !473
  %7 = load ptr, ptr %3, align 8, !dbg !474
  %8 = getelementptr inbounds %struct.vatomicptr_s, ptr %7, i32 0, i32 0, !dbg !475
  %9 = call ptr asm sideeffect "ldar ${0:x}, $2\0Acmp ${0:x}, ${1:x}\0Ab.ne 2f\0Asevl\0A.align 5\0A1:\0Awfe\0Aldaxr ${0:x}, $2\0Acmp ${0:x},  ${1:x}\0Ab.eq 1b\0A2:\0A", "=&r,r,*Q,~{memory},~{cc}"(ptr %6, ptr elementtype(ptr) %8) #5, !dbg !476, !srcloc !477
  store ptr %9, ptr %5, align 8, !dbg !476
  %10 = load ptr, ptr %5, align 8, !dbg !478
  ret ptr %10, !dbg !479
}

; Function Attrs: noinline nounwind optnone uwtable
define internal ptr @vatomicptr_read_acq(ptr noundef %0) #0 !dbg !480 {
  %2 = alloca ptr, align 8
  %3 = alloca ptr, align 8
  store ptr %0, ptr %2, align 8
    #dbg_declare(ptr %2, !483, !DIExpression(), !484)
    #dbg_declare(ptr %3, !485, !DIExpression(), !486)
  %4 = load ptr, ptr %2, align 8, !dbg !487
  %5 = getelementptr inbounds %struct.vatomicptr_s, ptr %4, i32 0, i32 0, !dbg !488
  %6 = call ptr asm sideeffect "ldar ${0:x}, $1", "=&r,*Q,~{memory}"(ptr elementtype(ptr) %5) #5, !dbg !489, !srcloc !490
  store ptr %6, ptr %3, align 8, !dbg !489
  %7 = load ptr, ptr %3, align 8, !dbg !491
  ret ptr %7, !dbg !492
}

; Function Attrs: noinline nounwind optnone uwtable
define internal ptr @vatomicptr_read_rlx(ptr noundef %0) #0 !dbg !493 {
  %2 = alloca ptr, align 8
  %3 = alloca ptr, align 8
  store ptr %0, ptr %2, align 8
    #dbg_declare(ptr %2, !494, !DIExpression(), !495)
    #dbg_declare(ptr %3, !496, !DIExpression(), !497)
  %4 = load ptr, ptr %2, align 8, !dbg !498
  %5 = getelementptr inbounds %struct.vatomicptr_s, ptr %4, i32 0, i32 0, !dbg !499
  %6 = call ptr asm sideeffect "ldr ${0:x}, $1", "=&r,*Q,~{memory}"(ptr elementtype(ptr) %5) #5, !dbg !500, !srcloc !501
  store ptr %6, ptr %3, align 8, !dbg !500
  %7 = load ptr, ptr %3, align 8, !dbg !502
  ret ptr %7, !dbg !503
}

; Function Attrs: noinline nounwind optnone uwtable
define internal ptr @vatomicptr_cmpxchg_rel(ptr noundef %0, ptr noundef %1, ptr noundef %2) #0 !dbg !504 {
  %4 = alloca ptr, align 8
  %5 = alloca ptr, align 8
  %6 = alloca ptr, align 8
  %7 = alloca ptr, align 8
  %8 = alloca i32, align 4
  store ptr %0, ptr %4, align 8
    #dbg_declare(ptr %4, !507, !DIExpression(), !508)
  store ptr %1, ptr %5, align 8
    #dbg_declare(ptr %5, !509, !DIExpression(), !510)
  store ptr %2, ptr %6, align 8
    #dbg_declare(ptr %6, !511, !DIExpression(), !512)
    #dbg_declare(ptr %7, !513, !DIExpression(), !514)
    #dbg_declare(ptr %8, !515, !DIExpression(), !516)
  %9 = load ptr, ptr %6, align 8, !dbg !517
  %10 = load ptr, ptr %5, align 8, !dbg !518
  %11 = load ptr, ptr %4, align 8, !dbg !519
  %12 = getelementptr inbounds %struct.vatomicptr_s, ptr %11, i32 0, i32 0, !dbg !520
  %13 = call { ptr, i32 } asm sideeffect "prfm pstl1strm, $4\0A1:\0Aldxr ${0:x}, $4\0Acmp ${0:x}, ${3:x}\0Ab.ne 2f\0Astlxr  ${1:w}, ${2:x}, $4\0Acbnz ${1:w}, 1b\0A2:\0A", "=&r,=&r,r,r,*Q,~{memory},~{cc}"(ptr %9, ptr %10, ptr elementtype(ptr) %12) #5, !dbg !521, !srcloc !522
  %14 = extractvalue { ptr, i32 } %13, 0, !dbg !521
  %15 = extractvalue { ptr, i32 } %13, 1, !dbg !521
  store ptr %14, ptr %7, align 8, !dbg !521
  store i32 %15, ptr %8, align 4, !dbg !521
  %16 = load ptr, ptr %7, align 8, !dbg !523
  ret ptr %16, !dbg !524
}

; Function Attrs: noinline nounwind optnone uwtable
define internal ptr @vatomicptr_xchg_rlx(ptr noundef %0, ptr noundef %1) #0 !dbg !525 {
  %3 = alloca ptr, align 8
  %4 = alloca ptr, align 8
  %5 = alloca ptr, align 8
  %6 = alloca i32, align 4
  store ptr %0, ptr %3, align 8
    #dbg_declare(ptr %3, !526, !DIExpression(), !527)
  store ptr %1, ptr %4, align 8
    #dbg_declare(ptr %4, !528, !DIExpression(), !529)
    #dbg_declare(ptr %5, !530, !DIExpression(), !531)
    #dbg_declare(ptr %6, !532, !DIExpression(), !533)
  %7 = load ptr, ptr %4, align 8, !dbg !534
  %8 = load ptr, ptr %3, align 8, !dbg !535
  %9 = getelementptr inbounds %struct.vatomicptr_s, ptr %8, i32 0, i32 0, !dbg !536
  %10 = call { ptr, i32 } asm sideeffect "prfm pstl1strm, $3\0A1:\0Aldxr ${0:x}, $3\0Astxr  ${1:w}, ${2:x}, $3\0Acbnz ${1:w}, 1b\0A", "=&r,=&r,r,*Q,~{memory}"(ptr %7, ptr elementtype(ptr) %9) #5, !dbg !537, !srcloc !538
  %11 = extractvalue { ptr, i32 } %10, 0, !dbg !537
  %12 = extractvalue { ptr, i32 } %10, 1, !dbg !537
  store ptr %11, ptr %5, align 8, !dbg !537
  store i32 %12, ptr %6, align 4, !dbg !537
  %13 = load ptr, ptr %5, align 8, !dbg !539
  ret ptr %13, !dbg !540
}

; Function Attrs: noinline nounwind optnone uwtable
define internal i32 @_cnalock_keep_lock_local() #0 !dbg !72 {
  %1 = load i32, ptr @_cnalock_keep_lock_local.cnt, align 4, !dbg !541
  %2 = add i32 %1, 1, !dbg !542
  %3 = urem i32 %2, 16384, !dbg !543
  store i32 %3, ptr @_cnalock_keep_lock_local.cnt, align 4, !dbg !544
  ret i32 %3, !dbg !545
}

; Function Attrs: noinline nounwind optnone uwtable
define internal ptr @_cnalock_find_successor(ptr noundef %0, i32 noundef %1) #0 !dbg !546 {
  %3 = alloca ptr, align 8
  %4 = alloca ptr, align 8
  %5 = alloca i32, align 4
  %6 = alloca ptr, align 8
  %7 = alloca i32, align 4
  %8 = alloca ptr, align 8
  %9 = alloca ptr, align 8
  %10 = alloca ptr, align 8
  %11 = alloca ptr, align 8
  %12 = alloca ptr, align 8
  store ptr %0, ptr %4, align 8
    #dbg_declare(ptr %4, !549, !DIExpression(), !550)
  store i32 %1, ptr %5, align 4
    #dbg_declare(ptr %5, !551, !DIExpression(), !552)
    #dbg_declare(ptr %6, !553, !DIExpression(), !554)
  %13 = load ptr, ptr %4, align 8, !dbg !555
  %14 = getelementptr inbounds %struct.cna_node_s, ptr %13, i32 0, i32 1, !dbg !556
  %15 = call ptr @vatomicptr_read_rlx(ptr noundef %14), !dbg !557
  store ptr %15, ptr %6, align 8, !dbg !554
    #dbg_declare(ptr %7, !558, !DIExpression(), !559)
  %16 = load ptr, ptr %4, align 8, !dbg !560
  %17 = getelementptr inbounds %struct.cna_node_s, ptr %16, i32 0, i32 2, !dbg !561
  %18 = call i32 @vatomic32_read_rlx(ptr noundef %17), !dbg !562
  store i32 %18, ptr %7, align 4, !dbg !559
  %19 = load i32, ptr %7, align 4, !dbg !563
  %20 = icmp eq i32 %19, -1, !dbg !565
  br i1 %20, label %21, label %23, !dbg !566

21:                                               ; preds = %2
  %22 = load i32, ptr %5, align 4, !dbg !567
  store i32 %22, ptr %7, align 4, !dbg !569
  br label %23, !dbg !570

23:                                               ; preds = %21, %2
    #dbg_declare(ptr %8, !571, !DIExpression(), !572)
  %24 = load ptr, ptr %6, align 8, !dbg !573
  store ptr %24, ptr %8, align 8, !dbg !572
    #dbg_declare(ptr %9, !574, !DIExpression(), !575)
  %25 = load ptr, ptr %6, align 8, !dbg !576
  store ptr %25, ptr %9, align 8, !dbg !575
    #dbg_declare(ptr %10, !577, !DIExpression(), !578)
  %26 = load ptr, ptr %6, align 8, !dbg !579
  store ptr %26, ptr %10, align 8, !dbg !581
  br label %27, !dbg !582

27:                                               ; preds = %39, %23
  %28 = load ptr, ptr %10, align 8, !dbg !583
  %29 = icmp ne ptr %28, null, !dbg !583
  br i1 %29, label %30, label %36, !dbg !585

30:                                               ; preds = %27
  %31 = load ptr, ptr %10, align 8, !dbg !586
  %32 = getelementptr inbounds %struct.cna_node_s, ptr %31, i32 0, i32 2, !dbg !587
  %33 = call i32 @vatomic32_read_rlx(ptr noundef %32), !dbg !588
  %34 = load i32, ptr %7, align 4, !dbg !589
  %35 = icmp ne i32 %33, %34, !dbg !590
  br label %36

36:                                               ; preds = %30, %27
  %37 = phi i1 [ false, %27 ], [ %35, %30 ], !dbg !591
  br i1 %37, label %38, label %44, !dbg !592

38:                                               ; preds = %36
  br label %39, !dbg !593

39:                                               ; preds = %38
  %40 = load ptr, ptr %10, align 8, !dbg !595
  store ptr %40, ptr %9, align 8, !dbg !596
  %41 = load ptr, ptr %10, align 8, !dbg !597
  %42 = getelementptr inbounds %struct.cna_node_s, ptr %41, i32 0, i32 1, !dbg !598
  %43 = call ptr @vatomicptr_read_acq(ptr noundef %42), !dbg !599
  store ptr %43, ptr %10, align 8, !dbg !600
  br label %27, !dbg !601, !llvm.loop !602

44:                                               ; preds = %36
  %45 = load ptr, ptr %10, align 8, !dbg !604
  %46 = icmp ne ptr %45, null, !dbg !604
  br i1 %46, label %48, label %47, !dbg !606

47:                                               ; preds = %44
  store ptr null, ptr %3, align 8, !dbg !607
  br label %74, !dbg !607

48:                                               ; preds = %44
  %49 = load ptr, ptr %10, align 8, !dbg !609
  %50 = load ptr, ptr %6, align 8, !dbg !611
  %51 = icmp eq ptr %49, %50, !dbg !612
  br i1 %51, label %52, label %54, !dbg !613

52:                                               ; preds = %48
  %53 = load ptr, ptr %6, align 8, !dbg !614
  store ptr %53, ptr %3, align 8, !dbg !616
  br label %74, !dbg !616

54:                                               ; preds = %48
    #dbg_declare(ptr %11, !617, !DIExpression(), !618)
  %55 = load ptr, ptr %4, align 8, !dbg !619
  %56 = getelementptr inbounds %struct.cna_node_s, ptr %55, i32 0, i32 0, !dbg !620
  %57 = call ptr @vatomicptr_read_rlx(ptr noundef %56), !dbg !621
  store ptr %57, ptr %11, align 8, !dbg !618
  %58 = load ptr, ptr %11, align 8, !dbg !622
  %59 = icmp ugt ptr %58, inttoptr (i64 1 to ptr), !dbg !624
  br i1 %59, label %60, label %66, !dbg !625

60:                                               ; preds = %54
    #dbg_declare(ptr %12, !626, !DIExpression(), !628)
  %61 = load ptr, ptr %11, align 8, !dbg !629
  %62 = getelementptr inbounds %struct.cna_node_s, ptr %61, i32 0, i32 1, !dbg !630
  %63 = load ptr, ptr %8, align 8, !dbg !631
  %64 = call ptr @vatomicptr_xchg_rlx(ptr noundef %62, ptr noundef %63), !dbg !632
  store ptr %64, ptr %12, align 8, !dbg !628
  %65 = load ptr, ptr %12, align 8, !dbg !633
  store ptr %65, ptr %8, align 8, !dbg !634
  br label %66, !dbg !635

66:                                               ; preds = %60, %54
  %67 = load ptr, ptr %9, align 8, !dbg !636
  %68 = getelementptr inbounds %struct.cna_node_s, ptr %67, i32 0, i32 1, !dbg !637
  %69 = load ptr, ptr %8, align 8, !dbg !638
  call void @vatomicptr_write_rlx(ptr noundef %68, ptr noundef %69), !dbg !639
  %70 = load ptr, ptr %4, align 8, !dbg !640
  %71 = getelementptr inbounds %struct.cna_node_s, ptr %70, i32 0, i32 0, !dbg !641
  %72 = load ptr, ptr %9, align 8, !dbg !642
  call void @vatomicptr_write_rlx(ptr noundef %71, ptr noundef %72), !dbg !643
  %73 = load ptr, ptr %10, align 8, !dbg !644
  store ptr %73, ptr %3, align 8, !dbg !645
  br label %74, !dbg !645

74:                                               ; preds = %66, %52, %47
  %75 = load ptr, ptr %3, align 8, !dbg !646
  ret ptr %75, !dbg !646
}

; Function Attrs: noinline nounwind optnone uwtable
define internal i32 @vatomic32_read_rlx(ptr noundef %0) #0 !dbg !647 {
  %2 = alloca ptr, align 8
  %3 = alloca i32, align 4
  store ptr %0, ptr %2, align 8
    #dbg_declare(ptr %2, !652, !DIExpression(), !653)
    #dbg_declare(ptr %3, !654, !DIExpression(), !655)
  %4 = load ptr, ptr %2, align 8, !dbg !656
  %5 = getelementptr inbounds %struct.vatomic32_s, ptr %4, i32 0, i32 0, !dbg !657
  %6 = call i32 asm sideeffect "ldr ${0:w}, $1", "=&r,*Q,~{memory}"(ptr elementtype(i32) %5) #5, !dbg !658, !srcloc !659
  store i32 %6, ptr %3, align 4, !dbg !658
  %7 = load i32, ptr %3, align 4, !dbg !660
  ret i32 %7, !dbg !661
}

attributes #0 = { noinline nounwind optnone uwtable "frame-pointer"="non-leaf" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="generic" "target-features"="+fp-armv8,+neon,+v8a,-fmv" }
attributes #1 = { cold noreturn nounwind "frame-pointer"="non-leaf" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="generic" "target-features"="+fp-armv8,+neon,+v8a,-fmv" }
attributes #2 = { nounwind "frame-pointer"="non-leaf" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="generic" "target-features"="+fp-armv8,+neon,+v8a,-fmv" }
attributes #3 = { "frame-pointer"="non-leaf" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="generic" "target-features"="+fp-armv8,+neon,+v8a,-fmv" }
attributes #4 = { cold noreturn nounwind }
attributes #5 = { nounwind }

!llvm.dbg.cu = !{!2}
!llvm.module.flags = !{!75, !76, !77, !78, !79, !80, !81}
!llvm.ident = !{!82}

!0 = !DIGlobalVariableExpression(var: !1, expr: !DIExpression())
!1 = distinct !DIGlobalVariable(name: "g_cs_x", scope: !2, file: !37, line: 105, type: !28, isLocal: true, isDefinition: true)
!2 = distinct !DICompileUnit(language: DW_LANG_C11, file: !3, producer: "Debian clang version 19.1.7 (3+b1)", isOptimized: false, runtimeVersion: 0, emissionKind: FullDebug, retainedTypes: !4, globals: !34, splitDebugInlining: false, nameTableKind: None)
!3 = !DIFile(filename: "/opt/libvsync/test/spinlock/cnalock.c", directory: "/opt/dat3m", checksumkind: CSK_MD5, checksum: "e1d1f815fdae065e7d56f044531c15cc")
!4 = !{!5, !6, !11}
!5 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: null, size: 64)
!6 = !DIDerivedType(tag: DW_TAG_typedef, name: "vuintptr_t", file: !7, line: 45, baseType: !8)
!7 = !DIFile(filename: "libvsync/vatomic/include/vsync/vtypes.h", directory: "/opt", checksumkind: CSK_MD5, checksum: "0a645497e60a8b001027a35c80aef64e")
!8 = !DIDerivedType(tag: DW_TAG_typedef, name: "uintptr_t", file: !9, line: 79, baseType: !10)
!9 = !DIFile(filename: "/usr/aarch64-linux-gnu/include/stdint.h", directory: "", checksumkind: CSK_MD5, checksum: "a010b332c1b55b6d664dc31f0502baaf")
!10 = !DIBasicType(name: "unsigned long", size: 64, encoding: DW_ATE_unsigned)
!11 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !12, size: 64)
!12 = !DIDerivedType(tag: DW_TAG_typedef, name: "cna_node_t", file: !13, line: 34, baseType: !14)
!13 = !DIFile(filename: "libvsync/include/vsync/spinlock/cnalock.h", directory: "/opt", checksumkind: CSK_MD5, checksum: "dff71c1bc7d0265468f341c2ad207a8d")
!14 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "cna_node_s", file: !13, line: 30, size: 1024, align: 1024, elements: !15)
!15 = !{!16, !22, !23}
!16 = !DIDerivedType(tag: DW_TAG_member, name: "spin", scope: !14, file: !13, line: 31, baseType: !17, size: 64, align: 64)
!17 = !DIDerivedType(tag: DW_TAG_typedef, name: "vatomicptr_t", file: !18, line: 45, baseType: !19)
!18 = !DIFile(filename: "libvsync/vatomic/include/vsync/atomic/internal/types.h", directory: "/opt", checksumkind: CSK_MD5, checksum: "4649bfff29481cecec17d9044409fd19")
!19 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "vatomicptr_s", file: !18, line: 43, size: 64, align: 64, elements: !20)
!20 = !{!21}
!21 = !DIDerivedType(tag: DW_TAG_member, name: "_v", scope: !19, file: !18, line: 44, baseType: !5, size: 64)
!22 = !DIDerivedType(tag: DW_TAG_member, name: "next", scope: !14, file: !13, line: 32, baseType: !17, size: 64, align: 64, offset: 64)
!23 = !DIDerivedType(tag: DW_TAG_member, name: "node", scope: !14, file: !13, line: 33, baseType: !24, size: 32, align: 32, offset: 128)
!24 = !DIDerivedType(tag: DW_TAG_typedef, name: "vatomic32_t", file: !18, line: 35, baseType: !25)
!25 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "vatomic32_s", file: !18, line: 33, size: 32, align: 32, elements: !26)
!26 = !{!27}
!27 = !DIDerivedType(tag: DW_TAG_member, name: "_v", scope: !25, file: !18, line: 34, baseType: !28, size: 32)
!28 = !DIDerivedType(tag: DW_TAG_typedef, name: "vuint32_t", file: !7, line: 43, baseType: !29)
!29 = !DIDerivedType(tag: DW_TAG_typedef, name: "uint32_t", file: !30, line: 26, baseType: !31)
!30 = !DIFile(filename: "/usr/aarch64-linux-gnu/include/bits/stdint-uintn.h", directory: "", checksumkind: CSK_MD5, checksum: "006a4d9ce94ea5734db820ef3fdd4790")
!31 = !DIDerivedType(tag: DW_TAG_typedef, name: "__uint32_t", file: !32, line: 42, baseType: !33)
!32 = !DIFile(filename: "/usr/aarch64-linux-gnu/include/bits/types.h", directory: "", checksumkind: CSK_MD5, checksum: "0737a53e1b85eab0e0ba9675962d13f4")
!33 = !DIBasicType(name: "unsigned int", size: 32, encoding: DW_ATE_unsigned)
!34 = !{!35, !42, !47, !51, !56, !63, !0, !68, !70}
!35 = !DIGlobalVariableExpression(var: !36, expr: !DIExpression())
!36 = distinct !DIGlobalVariable(scope: null, file: !37, line: 117, type: !38, isLocal: true, isDefinition: true)
!37 = !DIFile(filename: "libvsync/test/include/test/boilerplate/lock.h", directory: "/opt", checksumkind: CSK_MD5, checksum: "626073edf362a45241492ee04d206b12")
!38 = !DICompositeType(tag: DW_TAG_array_type, baseType: !39, size: 136, elements: !40)
!39 = !DIBasicType(name: "char", size: 8, encoding: DW_ATE_unsigned_char)
!40 = !{!41}
!41 = !DISubrange(count: 17)
!42 = !DIGlobalVariableExpression(var: !43, expr: !DIExpression())
!43 = distinct !DIGlobalVariable(scope: null, file: !37, line: 117, type: !44, isLocal: true, isDefinition: true)
!44 = !DICompositeType(tag: DW_TAG_array_type, baseType: !39, size: 408, elements: !45)
!45 = !{!46}
!46 = !DISubrange(count: 51)
!47 = !DIGlobalVariableExpression(var: !48, expr: !DIExpression())
!48 = distinct !DIGlobalVariable(scope: null, file: !37, line: 117, type: !49, isLocal: true, isDefinition: true)
!49 = !DICompositeType(tag: DW_TAG_array_type, baseType: !50, size: 136, elements: !40)
!50 = !DIDerivedType(tag: DW_TAG_const_type, baseType: !39)
!51 = !DIGlobalVariableExpression(var: !52, expr: !DIExpression())
!52 = distinct !DIGlobalVariable(scope: null, file: !37, line: 118, type: !53, isLocal: true, isDefinition: true)
!53 = !DICompositeType(tag: DW_TAG_array_type, baseType: !39, size: 176, elements: !54)
!54 = !{!55}
!55 = !DISubrange(count: 22)
!56 = !DIGlobalVariableExpression(var: !57, expr: !DIExpression())
!57 = distinct !DIGlobalVariable(name: "lock", scope: !2, file: !58, line: 17, type: !59, isLocal: false, isDefinition: true)
!58 = !DIFile(filename: "libvsync/test/spinlock/cnalock.c", directory: "/opt", checksumkind: CSK_MD5, checksum: "e1d1f815fdae065e7d56f044531c15cc")
!59 = !DIDerivedType(tag: DW_TAG_typedef, name: "cnalock_t", file: !13, line: 38, baseType: !60)
!60 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "cnalock_s", file: !13, line: 36, size: 64, elements: !61)
!61 = !{!62}
!62 = !DIDerivedType(tag: DW_TAG_member, name: "tail", scope: !60, file: !13, line: 37, baseType: !17, size: 64, align: 64)
!63 = !DIGlobalVariableExpression(var: !64, expr: !DIExpression())
!64 = distinct !DIGlobalVariable(name: "nodes", scope: !2, file: !58, line: 18, type: !65, isLocal: false, isDefinition: true)
!65 = !DICompositeType(tag: DW_TAG_array_type, baseType: !14, size: 5120, align: 1024, elements: !66)
!66 = !{!67}
!67 = !DISubrange(count: 5)
!68 = !DIGlobalVariableExpression(var: !69, expr: !DIExpression())
!69 = distinct !DIGlobalVariable(name: "g_cs_y", scope: !2, file: !37, line: 106, type: !28, isLocal: true, isDefinition: true)
!70 = !DIGlobalVariableExpression(var: !71, expr: !DIExpression())
!71 = distinct !DIGlobalVariable(name: "cnt", scope: !72, file: !13, line: 106, type: !28, isLocal: true, isDefinition: true)
!72 = distinct !DISubprogram(name: "_cnalock_keep_lock_local", scope: !13, file: !13, line: 101, type: !73, scopeLine: 102, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2)
!73 = !DISubroutineType(types: !74)
!74 = !{!28}
!75 = !{i32 7, !"Dwarf Version", i32 5}
!76 = !{i32 2, !"Debug Info Version", i32 3}
!77 = !{i32 1, !"wchar_size", i32 4}
!78 = !{i32 8, !"PIC Level", i32 2}
!79 = !{i32 7, !"PIE Level", i32 2}
!80 = !{i32 7, !"uwtable", i32 2}
!81 = !{i32 7, !"frame-pointer", i32 1}
!82 = !{!"Debian clang version 19.1.7 (3+b1)"}
!83 = distinct !DISubprogram(name: "init", scope: !37, file: !37, line: 73, type: !84, scopeLine: 74, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !2)
!84 = !DISubroutineType(types: !85)
!85 = !{null}
!86 = !DILocation(line: 75, column: 1, scope: !83)
!87 = distinct !DISubprogram(name: "fini", scope: !37, file: !37, line: 91, type: !84, scopeLine: 92, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !2)
!88 = !DILocation(line: 93, column: 1, scope: !87)
!89 = distinct !DISubprogram(name: "cs", scope: !37, file: !37, line: 109, type: !84, scopeLine: 110, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !2)
!90 = !DILocation(line: 111, column: 11, scope: !89)
!91 = !DILocation(line: 112, column: 11, scope: !89)
!92 = !DILocation(line: 113, column: 1, scope: !89)
!93 = distinct !DISubprogram(name: "check", scope: !37, file: !37, line: 115, type: !84, scopeLine: 116, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !2)
!94 = !DILocation(line: 117, column: 5, scope: !95)
!95 = distinct !DILexicalBlock(scope: !96, file: !37, line: 117, column: 5)
!96 = distinct !DILexicalBlock(scope: !93, file: !37, line: 117, column: 5)
!97 = !DILocation(line: 117, column: 5, scope: !96)
!98 = !DILocation(line: 118, column: 5, scope: !99)
!99 = distinct !DILexicalBlock(scope: !100, file: !37, line: 118, column: 5)
!100 = distinct !DILexicalBlock(scope: !93, file: !37, line: 118, column: 5)
!101 = !DILocation(line: 118, column: 5, scope: !100)
!102 = !DILocation(line: 119, column: 1, scope: !93)
!103 = distinct !DISubprogram(name: "main", scope: !37, file: !37, line: 145, type: !104, scopeLine: 146, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !2, retainedNodes: !107)
!104 = !DISubroutineType(types: !105)
!105 = !{!106}
!106 = !DIBasicType(name: "int", size: 32, encoding: DW_ATE_signed)
!107 = !{}
!108 = !DILocalVariable(name: "t", scope: !103, file: !37, line: 147, type: !109)
!109 = !DICompositeType(tag: DW_TAG_array_type, baseType: !110, size: 320, elements: !66)
!110 = !DIDerivedType(tag: DW_TAG_typedef, name: "pthread_t", file: !111, line: 27, baseType: !10)
!111 = !DIFile(filename: "/usr/aarch64-linux-gnu/include/bits/pthreadtypes.h", directory: "", checksumkind: CSK_MD5, checksum: "8e06fe5d0f3f3d4ee6a7a8929dd2b809")
!112 = !DILocation(line: 147, column: 15, scope: !103)
!113 = !DILocation(line: 154, column: 5, scope: !103)
!114 = !DILocalVariable(name: "i", scope: !115, file: !37, line: 156, type: !6)
!115 = distinct !DILexicalBlock(scope: !103, file: !37, line: 156, column: 5)
!116 = !DILocation(line: 156, column: 21, scope: !115)
!117 = !DILocation(line: 156, column: 10, scope: !115)
!118 = !DILocation(line: 156, column: 28, scope: !119)
!119 = distinct !DILexicalBlock(scope: !115, file: !37, line: 156, column: 5)
!120 = !DILocation(line: 156, column: 30, scope: !119)
!121 = !DILocation(line: 156, column: 5, scope: !115)
!122 = !DILocation(line: 157, column: 33, scope: !123)
!123 = distinct !DILexicalBlock(scope: !119, file: !37, line: 156, column: 47)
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
!134 = !DILocation(line: 160, column: 5, scope: !103)
!135 = !DILocalVariable(name: "i", scope: !136, file: !37, line: 162, type: !6)
!136 = distinct !DILexicalBlock(scope: !103, file: !37, line: 162, column: 5)
!137 = !DILocation(line: 162, column: 21, scope: !136)
!138 = !DILocation(line: 162, column: 10, scope: !136)
!139 = !DILocation(line: 162, column: 28, scope: !140)
!140 = distinct !DILexicalBlock(scope: !136, file: !37, line: 162, column: 5)
!141 = !DILocation(line: 162, column: 30, scope: !140)
!142 = !DILocation(line: 162, column: 5, scope: !136)
!143 = !DILocation(line: 163, column: 30, scope: !144)
!144 = distinct !DILexicalBlock(scope: !140, file: !37, line: 162, column: 47)
!145 = !DILocation(line: 163, column: 28, scope: !144)
!146 = !DILocation(line: 163, column: 15, scope: !144)
!147 = !DILocation(line: 164, column: 5, scope: !144)
!148 = !DILocation(line: 162, column: 43, scope: !140)
!149 = !DILocation(line: 162, column: 5, scope: !140)
!150 = distinct !{!150, !142, !151, !133}
!151 = !DILocation(line: 164, column: 5, scope: !136)
!152 = !DILocation(line: 171, column: 5, scope: !103)
!153 = !DILocation(line: 172, column: 5, scope: !103)
!154 = !DILocation(line: 174, column: 5, scope: !103)
!155 = distinct !DISubprogram(name: "run", scope: !37, file: !37, line: 123, type: !156, scopeLine: 124, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2, retainedNodes: !107)
!156 = !DISubroutineType(types: !157)
!157 = !{!5, !5}
!158 = !DILocalVariable(name: "arg", arg: 1, scope: !155, file: !37, line: 123, type: !5)
!159 = !DILocation(line: 123, column: 11, scope: !155)
!160 = !DILocalVariable(name: "tid", scope: !155, file: !37, line: 125, type: !28)
!161 = !DILocation(line: 125, column: 15, scope: !155)
!162 = !DILocation(line: 125, column: 33, scope: !155)
!163 = !DILocation(line: 125, column: 21, scope: !155)
!164 = !DILocalVariable(name: "i", scope: !165, file: !37, line: 129, type: !106)
!165 = distinct !DILexicalBlock(scope: !155, file: !37, line: 129, column: 5)
!166 = !DILocation(line: 129, column: 14, scope: !165)
!167 = !DILocation(line: 129, column: 10, scope: !165)
!168 = !DILocation(line: 129, column: 21, scope: !169)
!169 = distinct !DILexicalBlock(scope: !165, file: !37, line: 129, column: 5)
!170 = !DILocation(line: 129, column: 23, scope: !169)
!171 = !DILocation(line: 129, column: 28, scope: !169)
!172 = !DILocation(line: 129, column: 31, scope: !169)
!173 = !DILocation(line: 0, scope: !169)
!174 = !DILocation(line: 129, column: 5, scope: !165)
!175 = !DILocalVariable(name: "j", scope: !176, file: !37, line: 133, type: !106)
!176 = distinct !DILexicalBlock(scope: !177, file: !37, line: 133, column: 9)
!177 = distinct !DILexicalBlock(scope: !169, file: !37, line: 129, column: 63)
!178 = !DILocation(line: 133, column: 18, scope: !176)
!179 = !DILocation(line: 133, column: 14, scope: !176)
!180 = !DILocation(line: 133, column: 25, scope: !181)
!181 = distinct !DILexicalBlock(scope: !176, file: !37, line: 133, column: 9)
!182 = !DILocation(line: 133, column: 27, scope: !181)
!183 = !DILocation(line: 133, column: 32, scope: !181)
!184 = !DILocation(line: 133, column: 35, scope: !181)
!185 = !DILocation(line: 0, scope: !181)
!186 = !DILocation(line: 133, column: 9, scope: !176)
!187 = !DILocation(line: 134, column: 21, scope: !188)
!188 = distinct !DILexicalBlock(scope: !181, file: !37, line: 133, column: 67)
!189 = !DILocation(line: 134, column: 13, scope: !188)
!190 = !DILocation(line: 135, column: 13, scope: !188)
!191 = !DILocation(line: 136, column: 9, scope: !188)
!192 = !DILocation(line: 133, column: 63, scope: !181)
!193 = !DILocation(line: 133, column: 9, scope: !181)
!194 = distinct !{!194, !186, !195, !133}
!195 = !DILocation(line: 136, column: 9, scope: !176)
!196 = !DILocalVariable(name: "j", scope: !197, file: !37, line: 137, type: !106)
!197 = distinct !DILexicalBlock(scope: !177, file: !37, line: 137, column: 9)
!198 = !DILocation(line: 137, column: 18, scope: !197)
!199 = !DILocation(line: 137, column: 14, scope: !197)
!200 = !DILocation(line: 137, column: 25, scope: !201)
!201 = distinct !DILexicalBlock(scope: !197, file: !37, line: 137, column: 9)
!202 = !DILocation(line: 137, column: 27, scope: !201)
!203 = !DILocation(line: 137, column: 32, scope: !201)
!204 = !DILocation(line: 137, column: 35, scope: !201)
!205 = !DILocation(line: 0, scope: !201)
!206 = !DILocation(line: 137, column: 9, scope: !197)
!207 = !DILocation(line: 138, column: 21, scope: !208)
!208 = distinct !DILexicalBlock(scope: !201, file: !37, line: 137, column: 67)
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
!221 = distinct !DISubprogram(name: "post", scope: !58, file: !58, line: 21, type: !84, scopeLine: 22, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !2)
!222 = !DILocation(line: 26, column: 1, scope: !221)
!223 = distinct !DISubprogram(name: "acquire", scope: !58, file: !58, line: 31, type: !224, scopeLine: 32, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !2, retainedNodes: !107)
!224 = !DISubroutineType(types: !225)
!225 = !{null, !28}
!226 = !DILocalVariable(name: "tid", arg: 1, scope: !223, file: !58, line: 31, type: !28)
!227 = !DILocation(line: 31, column: 19, scope: !223)
!228 = !DILocation(line: 33, column: 35, scope: !223)
!229 = !DILocation(line: 33, column: 29, scope: !223)
!230 = !DILocation(line: 33, column: 41, scope: !223)
!231 = !DILocation(line: 33, column: 5, scope: !223)
!232 = !DILocation(line: 34, column: 1, scope: !223)
!233 = distinct !DISubprogram(name: "cnalock_acquire", scope: !13, file: !13, line: 73, type: !234, scopeLine: 74, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2, retainedNodes: !107)
!234 = !DISubroutineType(types: !235)
!235 = !{null, !236, !11, !28}
!236 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !59, size: 64)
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
!278 = distinct !DISubprogram(name: "release", scope: !58, file: !58, line: 37, type: !224, scopeLine: 38, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !2, retainedNodes: !107)
!279 = !DILocalVariable(name: "tid", arg: 1, scope: !278, file: !58, line: 37, type: !28)
!280 = !DILocation(line: 37, column: 19, scope: !278)
!281 = !DILocation(line: 39, column: 35, scope: !278)
!282 = !DILocation(line: 39, column: 29, scope: !278)
!283 = !DILocation(line: 39, column: 41, scope: !278)
!284 = !DILocation(line: 39, column: 5, scope: !278)
!285 = !DILocation(line: 40, column: 1, scope: !278)
!286 = distinct !DISubprogram(name: "cnalock_release", scope: !13, file: !13, line: 169, type: !234, scopeLine: 170, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2, retainedNodes: !107)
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
!403 = distinct !DISubprogram(name: "vatomicptr_write_rlx", scope: !404, file: !404, line: 326, type: !405, scopeLine: 327, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2, retainedNodes: !107)
!404 = !DIFile(filename: "libvsync/vatomic/include/vsync/atomic/internal/arm64.h", directory: "/opt", checksumkind: CSK_MD5, checksum: "fdf32aac19644e8cdd66098661af228a")
!405 = !DISubroutineType(types: !406)
!406 = !{null, !407, !5}
!407 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !17, size: 64)
!408 = !DILocalVariable(name: "a", arg: 1, scope: !403, file: !404, line: 326, type: !407)
!409 = !DILocation(line: 326, column: 36, scope: !403)
!410 = !DILocalVariable(name: "v", arg: 2, scope: !403, file: !404, line: 326, type: !5)
!411 = !DILocation(line: 326, column: 45, scope: !403)
!412 = !DILocation(line: 330, column: 32, scope: !403)
!413 = !DILocation(line: 330, column: 44, scope: !403)
!414 = !DILocation(line: 330, column: 47, scope: !403)
!415 = !DILocation(line: 328, column: 5, scope: !403)
!416 = !{i64 405035}
!417 = !DILocation(line: 332, column: 1, scope: !403)
!418 = distinct !DISubprogram(name: "vatomic32_write_rlx", scope: !404, file: !404, line: 242, type: !419, scopeLine: 243, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2, retainedNodes: !107)
!419 = !DISubroutineType(types: !420)
!420 = !{null, !421, !28}
!421 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !24, size: 64)
!422 = !DILocalVariable(name: "a", arg: 1, scope: !418, file: !404, line: 242, type: !421)
!423 = !DILocation(line: 242, column: 34, scope: !418)
!424 = !DILocalVariable(name: "v", arg: 2, scope: !418, file: !404, line: 242, type: !28)
!425 = !DILocation(line: 242, column: 47, scope: !418)
!426 = !DILocation(line: 246, column: 32, scope: !418)
!427 = !DILocation(line: 246, column: 44, scope: !418)
!428 = !DILocation(line: 246, column: 47, scope: !418)
!429 = !DILocation(line: 244, column: 5, scope: !418)
!430 = !{i64 402246}
!431 = !DILocation(line: 248, column: 1, scope: !418)
!432 = distinct !DISubprogram(name: "vatomicptr_xchg", scope: !433, file: !433, line: 199, type: !434, scopeLine: 200, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2, retainedNodes: !107)
!433 = !DIFile(filename: "libvsync/vatomic/include/vsync/atomic/internal/arm64_llsc.h", directory: "/opt", checksumkind: CSK_MD5, checksum: "454687bdc8d75c64732d9fde9a8a30a0")
!434 = !DISubroutineType(types: !435)
!435 = !{!5, !407, !5}
!436 = !DILocalVariable(name: "a", arg: 1, scope: !432, file: !433, line: 199, type: !407)
!437 = !DILocation(line: 199, column: 31, scope: !432)
!438 = !DILocalVariable(name: "v", arg: 2, scope: !432, file: !433, line: 199, type: !5)
!439 = !DILocation(line: 199, column: 40, scope: !432)
!440 = !DILocalVariable(name: "oldv", scope: !432, file: !433, line: 201, type: !5)
!441 = !DILocation(line: 201, column: 11, scope: !432)
!442 = !DILocalVariable(name: "tmp", scope: !432, file: !433, line: 202, type: !28)
!443 = !DILocation(line: 202, column: 15, scope: !432)
!444 = !DILocation(line: 210, column: 22, scope: !432)
!445 = !DILocation(line: 210, column: 34, scope: !432)
!446 = !DILocation(line: 210, column: 37, scope: !432)
!447 = !DILocation(line: 203, column: 5, scope: !432)
!448 = !{i64 459351, i64 459385, i64 459400, i64 459433, i64 459476}
!449 = !DILocation(line: 212, column: 12, scope: !432)
!450 = !DILocation(line: 212, column: 5, scope: !432)
!451 = distinct !DISubprogram(name: "vatomicptr_write_rel", scope: !404, file: !404, line: 312, type: !405, scopeLine: 313, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2, retainedNodes: !107)
!452 = !DILocalVariable(name: "a", arg: 1, scope: !451, file: !404, line: 312, type: !407)
!453 = !DILocation(line: 312, column: 36, scope: !451)
!454 = !DILocalVariable(name: "v", arg: 2, scope: !451, file: !404, line: 312, type: !5)
!455 = !DILocation(line: 312, column: 45, scope: !451)
!456 = !DILocation(line: 316, column: 32, scope: !451)
!457 = !DILocation(line: 316, column: 44, scope: !451)
!458 = !DILocation(line: 316, column: 47, scope: !451)
!459 = !DILocation(line: 314, column: 5, scope: !451)
!460 = !{i64 404564}
!461 = !DILocation(line: 318, column: 1, scope: !451)
!462 = distinct !DISubprogram(name: "vatomicptr_await_neq_acq", scope: !404, file: !404, line: 2072, type: !463, scopeLine: 2073, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2, retainedNodes: !107)
!463 = !DISubroutineType(types: !464)
!464 = !{!5, !465, !5}
!465 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !466, size: 64)
!466 = !DIDerivedType(tag: DW_TAG_const_type, baseType: !17)
!467 = !DILocalVariable(name: "a", arg: 1, scope: !462, file: !404, line: 2072, type: !465)
!468 = !DILocation(line: 2072, column: 46, scope: !462)
!469 = !DILocalVariable(name: "v", arg: 2, scope: !462, file: !404, line: 2072, type: !5)
!470 = !DILocation(line: 2072, column: 55, scope: !462)
!471 = !DILocalVariable(name: "val", scope: !462, file: !404, line: 2074, type: !5)
!472 = !DILocation(line: 2074, column: 11, scope: !462)
!473 = !DILocation(line: 2088, column: 21, scope: !462)
!474 = !DILocation(line: 2088, column: 33, scope: !462)
!475 = !DILocation(line: 2088, column: 36, scope: !462)
!476 = !DILocation(line: 2075, column: 5, scope: !462)
!477 = !{i64 450538, i64 450570, i64 450603, i64 450623, i64 450640, i64 450661, i64 450676, i64 450692, i64 450724, i64 450758, i64 450778}
!478 = !DILocation(line: 2090, column: 12, scope: !462)
!479 = !DILocation(line: 2090, column: 5, scope: !462)
!480 = distinct !DISubprogram(name: "vatomicptr_read_acq", scope: !404, file: !404, line: 182, type: !481, scopeLine: 183, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2, retainedNodes: !107)
!481 = !DISubroutineType(types: !482)
!482 = !{!5, !465}
!483 = !DILocalVariable(name: "a", arg: 1, scope: !480, file: !404, line: 182, type: !465)
!484 = !DILocation(line: 182, column: 41, scope: !480)
!485 = !DILocalVariable(name: "val", scope: !480, file: !404, line: 184, type: !5)
!486 = !DILocation(line: 184, column: 11, scope: !480)
!487 = !DILocation(line: 187, column: 32, scope: !480)
!488 = !DILocation(line: 187, column: 35, scope: !480)
!489 = !DILocation(line: 185, column: 5, scope: !480)
!490 = !{i64 400334}
!491 = !DILocation(line: 189, column: 12, scope: !480)
!492 = !DILocation(line: 189, column: 5, scope: !480)
!493 = distinct !DISubprogram(name: "vatomicptr_read_rlx", scope: !404, file: !404, line: 198, type: !481, scopeLine: 199, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2, retainedNodes: !107)
!494 = !DILocalVariable(name: "a", arg: 1, scope: !493, file: !404, line: 198, type: !465)
!495 = !DILocation(line: 198, column: 41, scope: !493)
!496 = !DILocalVariable(name: "val", scope: !493, file: !404, line: 200, type: !5)
!497 = !DILocation(line: 200, column: 11, scope: !493)
!498 = !DILocation(line: 203, column: 32, scope: !493)
!499 = !DILocation(line: 203, column: 35, scope: !493)
!500 = !DILocation(line: 201, column: 5, scope: !493)
!501 = !{i64 400834}
!502 = !DILocation(line: 205, column: 12, scope: !493)
!503 = !DILocation(line: 205, column: 5, scope: !493)
!504 = distinct !DISubprogram(name: "vatomicptr_cmpxchg_rel", scope: !433, file: !433, line: 537, type: !505, scopeLine: 538, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2, retainedNodes: !107)
!505 = !DISubroutineType(types: !506)
!506 = !{!5, !407, !5, !5}
!507 = !DILocalVariable(name: "a", arg: 1, scope: !504, file: !433, line: 537, type: !407)
!508 = !DILocation(line: 537, column: 38, scope: !504)
!509 = !DILocalVariable(name: "e", arg: 2, scope: !504, file: !433, line: 537, type: !5)
!510 = !DILocation(line: 537, column: 47, scope: !504)
!511 = !DILocalVariable(name: "v", arg: 3, scope: !504, file: !433, line: 537, type: !5)
!512 = !DILocation(line: 537, column: 56, scope: !504)
!513 = !DILocalVariable(name: "oldv", scope: !504, file: !433, line: 539, type: !5)
!514 = !DILocation(line: 539, column: 11, scope: !504)
!515 = !DILocalVariable(name: "tmp", scope: !504, file: !433, line: 540, type: !28)
!516 = !DILocation(line: 540, column: 15, scope: !504)
!517 = !DILocation(line: 551, column: 22, scope: !504)
!518 = !DILocation(line: 551, column: 36, scope: !504)
!519 = !DILocation(line: 551, column: 48, scope: !504)
!520 = !DILocation(line: 551, column: 51, scope: !504)
!521 = !DILocation(line: 541, column: 5, scope: !504)
!522 = !{i64 469689, i64 469723, i64 469738, i64 469770, i64 469804, i64 469824, i64 469867, i64 469896}
!523 = !DILocation(line: 553, column: 12, scope: !504)
!524 = !DILocation(line: 553, column: 5, scope: !504)
!525 = distinct !DISubprogram(name: "vatomicptr_xchg_rlx", scope: !433, file: !433, line: 265, type: !434, scopeLine: 266, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2, retainedNodes: !107)
!526 = !DILocalVariable(name: "a", arg: 1, scope: !525, file: !433, line: 265, type: !407)
!527 = !DILocation(line: 265, column: 35, scope: !525)
!528 = !DILocalVariable(name: "v", arg: 2, scope: !525, file: !433, line: 265, type: !5)
!529 = !DILocation(line: 265, column: 44, scope: !525)
!530 = !DILocalVariable(name: "oldv", scope: !525, file: !433, line: 267, type: !5)
!531 = !DILocation(line: 267, column: 11, scope: !525)
!532 = !DILocalVariable(name: "tmp", scope: !525, file: !433, line: 268, type: !28)
!533 = !DILocation(line: 268, column: 15, scope: !525)
!534 = !DILocation(line: 276, column: 22, scope: !525)
!535 = !DILocation(line: 276, column: 34, scope: !525)
!536 = !DILocation(line: 276, column: 37, scope: !525)
!537 = !DILocation(line: 269, column: 5, scope: !525)
!538 = !{i64 461320, i64 461354, i64 461369, i64 461401, i64 461443}
!539 = !DILocation(line: 278, column: 12, scope: !525)
!540 = !DILocation(line: 278, column: 5, scope: !525)
!541 = !DILocation(line: 107, column: 20, scope: !72)
!542 = !DILocation(line: 107, column: 24, scope: !72)
!543 = !DILocation(line: 107, column: 29, scope: !72)
!544 = !DILocation(line: 107, column: 17, scope: !72)
!545 = !DILocation(line: 107, column: 5, scope: !72)
!546 = distinct !DISubprogram(name: "_cnalock_find_successor", scope: !13, file: !13, line: 118, type: !547, scopeLine: 119, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2, retainedNodes: !107)
!547 = !DISubroutineType(types: !548)
!548 = !{!11, !11, !28}
!549 = !DILocalVariable(name: "me", arg: 1, scope: !546, file: !13, line: 118, type: !11)
!550 = !DILocation(line: 118, column: 37, scope: !546)
!551 = !DILocalVariable(name: "numa_node", arg: 2, scope: !546, file: !13, line: 118, type: !28)
!552 = !DILocation(line: 118, column: 51, scope: !546)
!553 = !DILocalVariable(name: "next", scope: !546, file: !13, line: 120, type: !11)
!554 = !DILocation(line: 120, column: 17, scope: !546)
!555 = !DILocation(line: 120, column: 46, scope: !546)
!556 = !DILocation(line: 120, column: 50, scope: !546)
!557 = !DILocation(line: 120, column: 25, scope: !546)
!558 = !DILocalVariable(name: "my_node", scope: !546, file: !13, line: 121, type: !28)
!559 = !DILocation(line: 121, column: 15, scope: !546)
!560 = !DILocation(line: 121, column: 45, scope: !546)
!561 = !DILocation(line: 121, column: 49, scope: !546)
!562 = !DILocation(line: 121, column: 25, scope: !546)
!563 = !DILocation(line: 122, column: 9, scope: !564)
!564 = distinct !DILexicalBlock(scope: !546, file: !13, line: 122, column: 9)
!565 = !DILocation(line: 122, column: 17, scope: !564)
!566 = !DILocation(line: 122, column: 9, scope: !546)
!567 = !DILocation(line: 123, column: 19, scope: !568)
!568 = distinct !DILexicalBlock(scope: !564, file: !13, line: 122, column: 40)
!569 = !DILocation(line: 123, column: 17, scope: !568)
!570 = !DILocation(line: 124, column: 5, scope: !568)
!571 = !DILocalVariable(name: "sec_head", scope: !546, file: !13, line: 126, type: !11)
!572 = !DILocation(line: 126, column: 17, scope: !546)
!573 = !DILocation(line: 126, column: 28, scope: !546)
!574 = !DILocalVariable(name: "sec_tail", scope: !546, file: !13, line: 127, type: !11)
!575 = !DILocation(line: 127, column: 17, scope: !546)
!576 = !DILocation(line: 127, column: 28, scope: !546)
!577 = !DILocalVariable(name: "cur", scope: !546, file: !13, line: 129, type: !11)
!578 = !DILocation(line: 129, column: 17, scope: !546)
!579 = !DILocation(line: 132, column: 21, scope: !580)
!580 = distinct !DILexicalBlock(scope: !546, file: !13, line: 132, column: 5)
!581 = !DILocation(line: 132, column: 19, scope: !580)
!582 = !DILocation(line: 132, column: 10, scope: !580)
!583 = !DILocation(line: 132, column: 27, scope: !584)
!584 = distinct !DILexicalBlock(scope: !580, file: !13, line: 132, column: 5)
!585 = !DILocation(line: 132, column: 31, scope: !584)
!586 = !DILocation(line: 132, column: 54, scope: !584)
!587 = !DILocation(line: 132, column: 59, scope: !584)
!588 = !DILocation(line: 132, column: 34, scope: !584)
!589 = !DILocation(line: 132, column: 68, scope: !584)
!590 = !DILocation(line: 132, column: 65, scope: !584)
!591 = !DILocation(line: 0, scope: !584)
!592 = !DILocation(line: 132, column: 5, scope: !580)
!593 = !DILocation(line: 133, column: 66, scope: !594)
!594 = distinct !DILexicalBlock(scope: !584, file: !13, line: 133, column: 65)
!595 = !DILocation(line: 133, column: 21, scope: !584)
!596 = !DILocation(line: 133, column: 19, scope: !584)
!597 = !DILocation(line: 133, column: 53, scope: !584)
!598 = !DILocation(line: 133, column: 58, scope: !584)
!599 = !DILocation(line: 133, column: 32, scope: !584)
!600 = !DILocation(line: 133, column: 30, scope: !584)
!601 = !DILocation(line: 132, column: 5, scope: !584)
!602 = distinct !{!602, !592, !603, !133}
!603 = !DILocation(line: 133, column: 66, scope: !580)
!604 = !DILocation(line: 135, column: 10, scope: !605)
!605 = distinct !DILexicalBlock(scope: !546, file: !13, line: 135, column: 9)
!606 = !DILocation(line: 135, column: 9, scope: !546)
!607 = !DILocation(line: 136, column: 9, scope: !608)
!608 = distinct !DILexicalBlock(scope: !605, file: !13, line: 135, column: 15)
!609 = !DILocation(line: 139, column: 9, scope: !610)
!610 = distinct !DILexicalBlock(scope: !546, file: !13, line: 139, column: 9)
!611 = !DILocation(line: 139, column: 16, scope: !610)
!612 = !DILocation(line: 139, column: 13, scope: !610)
!613 = !DILocation(line: 139, column: 9, scope: !546)
!614 = !DILocation(line: 140, column: 16, scope: !615)
!615 = distinct !DILexicalBlock(scope: !610, file: !13, line: 139, column: 22)
!616 = !DILocation(line: 140, column: 9, scope: !615)
!617 = !DILocalVariable(name: "spin", scope: !546, file: !13, line: 143, type: !11)
!618 = !DILocation(line: 143, column: 17, scope: !546)
!619 = !DILocation(line: 143, column: 45, scope: !546)
!620 = !DILocation(line: 143, column: 49, scope: !546)
!621 = !DILocation(line: 143, column: 24, scope: !546)
!622 = !DILocation(line: 145, column: 9, scope: !623)
!623 = distinct !DILexicalBlock(scope: !546, file: !13, line: 145, column: 9)
!624 = !DILocation(line: 145, column: 14, scope: !623)
!625 = !DILocation(line: 145, column: 9, scope: !546)
!626 = !DILocalVariable(name: "origSecHead", scope: !627, file: !13, line: 151, type: !11)
!627 = distinct !DILexicalBlock(scope: !623, file: !13, line: 145, column: 33)
!628 = !DILocation(line: 151, column: 21, scope: !627)
!629 = !DILocation(line: 151, column: 56, scope: !627)
!630 = !DILocation(line: 151, column: 62, scope: !627)
!631 = !DILocation(line: 151, column: 68, scope: !627)
!632 = !DILocation(line: 151, column: 35, scope: !627)
!633 = !DILocation(line: 152, column: 35, scope: !627)
!634 = !DILocation(line: 152, column: 33, scope: !627)
!635 = !DILocation(line: 153, column: 5, scope: !627)
!636 = !DILocation(line: 155, column: 27, scope: !546)
!637 = !DILocation(line: 155, column: 37, scope: !546)
!638 = !DILocation(line: 155, column: 43, scope: !546)
!639 = !DILocation(line: 155, column: 5, scope: !546)
!640 = !DILocation(line: 156, column: 27, scope: !546)
!641 = !DILocation(line: 156, column: 31, scope: !546)
!642 = !DILocation(line: 156, column: 37, scope: !546)
!643 = !DILocation(line: 156, column: 5, scope: !546)
!644 = !DILocation(line: 158, column: 12, scope: !546)
!645 = !DILocation(line: 158, column: 5, scope: !546)
!646 = !DILocation(line: 159, column: 1, scope: !546)
!647 = distinct !DISubprogram(name: "vatomic32_read_rlx", scope: !404, file: !404, line: 102, type: !648, scopeLine: 103, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2, retainedNodes: !107)
!648 = !DISubroutineType(types: !649)
!649 = !{!28, !650}
!650 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !651, size: 64)
!651 = !DIDerivedType(tag: DW_TAG_const_type, baseType: !24)
!652 = !DILocalVariable(name: "a", arg: 1, scope: !647, file: !404, line: 102, type: !650)
!653 = !DILocation(line: 102, column: 39, scope: !647)
!654 = !DILocalVariable(name: "val", scope: !647, file: !404, line: 104, type: !28)
!655 = !DILocation(line: 104, column: 15, scope: !647)
!656 = !DILocation(line: 107, column: 32, scope: !647)
!657 = !DILocation(line: 107, column: 35, scope: !647)
!658 = !DILocation(line: 105, column: 5, scope: !647)
!659 = !{i64 397862}
!660 = !DILocation(line: 109, column: 12, scope: !647)
!661 = !DILocation(line: 109, column: 5, scope: !647)
