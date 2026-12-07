; ModuleID = '/opt/libvsync/test/spinlock/mcslock.c'
source_filename = "/opt/libvsync/test/spinlock/mcslock.c"
target datalayout = "e-m:e-i8:8:32-i16:16:32-i64:64-i128:128-n32:64-S128-Fn32"
target triple = "aarch64-unknown-linux-gnu"

%struct.mcslock_s = type { %struct.vatomicptr_s }
%struct.vatomicptr_s = type { ptr }
%struct.mcs_node_s = type { %struct.vatomicptr_s, %struct.vatomic32_s }
%struct.vatomic32_s = type { i32 }

@g_cs_x = internal global i32 0, align 4, !dbg !0
@g_cs_y = internal global i32 0, align 4, !dbg !67
@.str = private unnamed_addr constant [17 x i8] c"g_cs_x == g_cs_y\00", align 1, !dbg !34
@.str.1 = private unnamed_addr constant [46 x i8] c"/opt/libvsync/include/test/boilerplate/lock.h\00", align 1, !dbg !41
@__PRETTY_FUNCTION__.check = private unnamed_addr constant [17 x i8] c"void check(void)\00", align 1, !dbg !46
@.str.2 = private unnamed_addr constant [22 x i8] c"g_cs_x == (3 + 1 + 0)\00", align 1, !dbg !50
@lock = dso_local global %struct.mcslock_s zeroinitializer, align 8, !dbg !55
@nodes = dso_local global [3 x %struct.mcs_node_s] zeroinitializer, align 8, !dbg !62

; Function Attrs: noinline nounwind optnone uwtable
define dso_local void @init() #0 !dbg !77 {
  ret void, !dbg !80
}

; Function Attrs: noinline nounwind optnone uwtable
define dso_local void @post() #0 !dbg !81 {
  ret void, !dbg !82
}

; Function Attrs: noinline nounwind optnone uwtable
define dso_local void @fini() #0 !dbg !83 {
  ret void, !dbg !84
}

; Function Attrs: noinline nounwind optnone uwtable
define dso_local void @cs() #0 !dbg !85 {
  %1 = load i32, ptr @g_cs_x, align 4, !dbg !86
  %2 = add i32 %1, 1, !dbg !86
  store i32 %2, ptr @g_cs_x, align 4, !dbg !86
  %3 = load i32, ptr @g_cs_y, align 4, !dbg !87
  %4 = add i32 %3, 1, !dbg !87
  store i32 %4, ptr @g_cs_y, align 4, !dbg !87
  ret void, !dbg !88
}

; Function Attrs: noinline nounwind optnone uwtable
define dso_local void @check() #0 !dbg !89 {
  %1 = load i32, ptr @g_cs_x, align 4, !dbg !90
  %2 = load i32, ptr @g_cs_y, align 4, !dbg !90
  %3 = icmp eq i32 %1, %2, !dbg !90
  br i1 %3, label %4, label %5, !dbg !93

4:                                                ; preds = %0
  br label %6, !dbg !93

5:                                                ; preds = %0
  call void @__assert_fail(ptr noundef @.str, ptr noundef @.str.1, i32 noundef 100, ptr noundef @__PRETTY_FUNCTION__.check) #4, !dbg !90
  unreachable, !dbg !90

6:                                                ; preds = %4
  %7 = load i32, ptr @g_cs_x, align 4, !dbg !94
  %8 = icmp eq i32 %7, 4, !dbg !94
  br i1 %8, label %9, label %10, !dbg !97

9:                                                ; preds = %6
  br label %11, !dbg !97

10:                                               ; preds = %6
  call void @__assert_fail(ptr noundef @.str.2, ptr noundef @.str.1, i32 noundef 101, ptr noundef @__PRETTY_FUNCTION__.check) #4, !dbg !94
  unreachable, !dbg !94

11:                                               ; preds = %9
  ret void, !dbg !98
}

; Function Attrs: cold noreturn nounwind
declare void @__assert_fail(ptr noundef, ptr noundef, i32 noundef, ptr noundef) #1

; Function Attrs: noinline nounwind optnone uwtable
define dso_local i32 @main() #0 !dbg !99 {
  %1 = alloca i32, align 4
  %2 = alloca [3 x i64], align 8
  %3 = alloca i64, align 8
  %4 = alloca i64, align 8
  store i32 0, ptr %1, align 4
    #dbg_declare(ptr %2, !104, !DIExpression(), !108)
  call void @init(), !dbg !109
  call void @verification_loop_bound(i32 noundef 4), !dbg !110
    #dbg_declare(ptr %3, !111, !DIExpression(), !113)
  store i64 0, ptr %3, align 8, !dbg !113
  br label %5, !dbg !114

5:                                                ; preds = %14, %0
  %6 = load i64, ptr %3, align 8, !dbg !115
  %7 = icmp ult i64 %6, 3, !dbg !117
  br i1 %7, label %8, label %17, !dbg !118

8:                                                ; preds = %5
  %9 = load i64, ptr %3, align 8, !dbg !119
  %10 = getelementptr inbounds [3 x i64], ptr %2, i64 0, i64 %9, !dbg !121
  %11 = load i64, ptr %3, align 8, !dbg !122
  %12 = inttoptr i64 %11 to ptr, !dbg !123
  %13 = call i32 @pthread_create(ptr noundef %10, ptr noundef null, ptr noundef @run, ptr noundef %12) #5, !dbg !124
  br label %14, !dbg !125

14:                                               ; preds = %8
  %15 = load i64, ptr %3, align 8, !dbg !126
  %16 = add i64 %15, 1, !dbg !126
  store i64 %16, ptr %3, align 8, !dbg !126
  br label %5, !dbg !127, !llvm.loop !128

17:                                               ; preds = %5
  call void @post(), !dbg !131
  call void @verification_loop_bound(i32 noundef 4), !dbg !132
    #dbg_declare(ptr %4, !133, !DIExpression(), !135)
  store i64 0, ptr %4, align 8, !dbg !135
  br label %18, !dbg !136

18:                                               ; preds = %26, %17
  %19 = load i64, ptr %4, align 8, !dbg !137
  %20 = icmp ult i64 %19, 3, !dbg !139
  br i1 %20, label %21, label %29, !dbg !140

21:                                               ; preds = %18
  %22 = load i64, ptr %4, align 8, !dbg !141
  %23 = getelementptr inbounds [3 x i64], ptr %2, i64 0, i64 %22, !dbg !143
  %24 = load i64, ptr %23, align 8, !dbg !143
  %25 = call i32 @pthread_join(i64 noundef %24, ptr noundef null), !dbg !144
  br label %26, !dbg !145

26:                                               ; preds = %21
  %27 = load i64, ptr %4, align 8, !dbg !146
  %28 = add i64 %27, 1, !dbg !146
  store i64 %28, ptr %4, align 8, !dbg !146
  br label %18, !dbg !147, !llvm.loop !148

29:                                               ; preds = %18
  call void @check(), !dbg !150
  call void @fini(), !dbg !151
  ret i32 0, !dbg !152
}

; Function Attrs: noinline nounwind optnone uwtable
define internal void @verification_loop_bound(i32 noundef %0) #0 !dbg !153 {
  %2 = alloca i32, align 4
  store i32 %0, ptr %2, align 4
    #dbg_declare(ptr %2, !157, !DIExpression(), !158)
  %3 = load i32, ptr %2, align 4, !dbg !159
  call void @__VERIFIER_loop_bound(i32 noundef %3), !dbg !160
  ret void, !dbg !161
}

; Function Attrs: nounwind
declare i32 @pthread_create(ptr noundef, ptr noundef, ptr noundef, ptr noundef) #2

; Function Attrs: noinline nounwind optnone uwtable
define internal ptr @run(ptr noundef %0) #0 !dbg !162 {
  %2 = alloca ptr, align 8
  %3 = alloca i32, align 4
  %4 = alloca i32, align 4
  %5 = alloca i32, align 4
  %6 = alloca i32, align 4
  store ptr %0, ptr %2, align 8
    #dbg_declare(ptr %2, !165, !DIExpression(), !166)
    #dbg_declare(ptr %3, !167, !DIExpression(), !168)
  %7 = load ptr, ptr %2, align 8, !dbg !169
  %8 = ptrtoint ptr %7 to i64, !dbg !170
  %9 = trunc i64 %8 to i32, !dbg !170
  store i32 %9, ptr %3, align 4, !dbg !168
  call void @verification_loop_bound(i32 noundef 3), !dbg !171
    #dbg_declare(ptr %4, !172, !DIExpression(), !174)
  store i32 0, ptr %4, align 4, !dbg !174
  br label %10, !dbg !175

10:                                               ; preds = %65, %1
  %11 = load i32, ptr %4, align 4, !dbg !176
  %12 = icmp eq i32 %11, 0, !dbg !178
  br i1 %12, label %22, label %13, !dbg !179

13:                                               ; preds = %10
  %14 = load i32, ptr %4, align 4, !dbg !180
  %15 = icmp eq i32 %14, 1, !dbg !180
  br i1 %15, label %16, label %20, !dbg !180

16:                                               ; preds = %13
  %17 = load i32, ptr %3, align 4, !dbg !180
  %18 = add i32 %17, 1, !dbg !180
  %19 = icmp ult i32 %18, 2, !dbg !180
  br label %20

20:                                               ; preds = %16, %13
  %21 = phi i1 [ false, %13 ], [ %19, %16 ], !dbg !181
  br label %22, !dbg !179

22:                                               ; preds = %20, %10
  %23 = phi i1 [ true, %10 ], [ %21, %20 ]
  br i1 %23, label %24, label %68, !dbg !182

24:                                               ; preds = %22
  call void @verification_loop_bound(i32 noundef 2), !dbg !183
    #dbg_declare(ptr %5, !185, !DIExpression(), !187)
  store i32 0, ptr %5, align 4, !dbg !187
  br label %25, !dbg !188

25:                                               ; preds = %41, %24
  %26 = load i32, ptr %5, align 4, !dbg !189
  %27 = icmp eq i32 %26, 0, !dbg !191
  br i1 %27, label %37, label %28, !dbg !192

28:                                               ; preds = %25
  %29 = load i32, ptr %5, align 4, !dbg !193
  %30 = icmp eq i32 %29, 1, !dbg !193
  br i1 %30, label %31, label %35, !dbg !193

31:                                               ; preds = %28
  %32 = load i32, ptr %3, align 4, !dbg !193
  %33 = add i32 %32, 1, !dbg !193
  %34 = icmp ult i32 %33, 1, !dbg !193
  br label %35

35:                                               ; preds = %31, %28
  %36 = phi i1 [ false, %28 ], [ %34, %31 ], !dbg !194
  br label %37, !dbg !192

37:                                               ; preds = %35, %25
  %38 = phi i1 [ true, %25 ], [ %36, %35 ]
  br i1 %38, label %39, label %44, !dbg !195

39:                                               ; preds = %37
  %40 = load i32, ptr %3, align 4, !dbg !196
  call void @acquire(i32 noundef %40), !dbg !198
  call void @cs(), !dbg !199
  br label %41, !dbg !200

41:                                               ; preds = %39
  %42 = load i32, ptr %5, align 4, !dbg !201
  %43 = add nsw i32 %42, 1, !dbg !201
  store i32 %43, ptr %5, align 4, !dbg !201
  br label %25, !dbg !202, !llvm.loop !203

44:                                               ; preds = %37
  call void @verification_loop_bound(i32 noundef 2), !dbg !205
    #dbg_declare(ptr %6, !206, !DIExpression(), !208)
  store i32 0, ptr %6, align 4, !dbg !208
  br label %45, !dbg !209

45:                                               ; preds = %61, %44
  %46 = load i32, ptr %6, align 4, !dbg !210
  %47 = icmp eq i32 %46, 0, !dbg !212
  br i1 %47, label %57, label %48, !dbg !213

48:                                               ; preds = %45
  %49 = load i32, ptr %6, align 4, !dbg !214
  %50 = icmp eq i32 %49, 1, !dbg !214
  br i1 %50, label %51, label %55, !dbg !214

51:                                               ; preds = %48
  %52 = load i32, ptr %3, align 4, !dbg !214
  %53 = add i32 %52, 1, !dbg !214
  %54 = icmp ult i32 %53, 1, !dbg !214
  br label %55

55:                                               ; preds = %51, %48
  %56 = phi i1 [ false, %48 ], [ %54, %51 ], !dbg !215
  br label %57, !dbg !213

57:                                               ; preds = %55, %45
  %58 = phi i1 [ true, %45 ], [ %56, %55 ]
  br i1 %58, label %59, label %64, !dbg !216

59:                                               ; preds = %57
  %60 = load i32, ptr %3, align 4, !dbg !217
  call void @release(i32 noundef %60), !dbg !219
  br label %61, !dbg !220

61:                                               ; preds = %59
  %62 = load i32, ptr %6, align 4, !dbg !221
  %63 = add nsw i32 %62, 1, !dbg !221
  store i32 %63, ptr %6, align 4, !dbg !221
  br label %45, !dbg !222, !llvm.loop !223

64:                                               ; preds = %57
  br label %65, !dbg !225

65:                                               ; preds = %64
  %66 = load i32, ptr %4, align 4, !dbg !226
  %67 = add nsw i32 %66, 1, !dbg !226
  store i32 %67, ptr %4, align 4, !dbg !226
  br label %10, !dbg !227, !llvm.loop !228

68:                                               ; preds = %22
  ret ptr null, !dbg !230
}

declare i32 @pthread_join(i64 noundef, ptr noundef) #3

; Function Attrs: noinline nounwind optnone uwtable
define dso_local void @acquire(i32 noundef %0) #0 !dbg !231 {
  %2 = alloca i32, align 4
  %3 = alloca i8, align 1
  store i32 %0, ptr %2, align 4
    #dbg_declare(ptr %2, !232, !DIExpression(), !233)
  %4 = load i32, ptr %2, align 4, !dbg !234
  %5 = icmp eq i32 %4, 2, !dbg !236
  br i1 %5, label %6, label %14, !dbg !237

6:                                                ; preds = %1
    #dbg_declare(ptr %3, !238, !DIExpression(), !242)
  %7 = load i32, ptr %2, align 4, !dbg !243
  %8 = zext i32 %7 to i64, !dbg !244
  %9 = getelementptr inbounds [3 x %struct.mcs_node_s], ptr @nodes, i64 0, i64 %8, !dbg !244
  %10 = call i1 @mcslock_tryacquire(ptr noundef @lock, ptr noundef %9), !dbg !245
  %11 = zext i1 %10 to i8, !dbg !242
  store i8 %11, ptr %3, align 1, !dbg !242
  %12 = load i8, ptr %3, align 1, !dbg !246
  %13 = trunc i8 %12 to i1, !dbg !246
  call void @verification_assume(i1 noundef %13), !dbg !247
  br label %18, !dbg !248

14:                                               ; preds = %1
  %15 = load i32, ptr %2, align 4, !dbg !249
  %16 = zext i32 %15 to i64, !dbg !251
  %17 = getelementptr inbounds [3 x %struct.mcs_node_s], ptr @nodes, i64 0, i64 %16, !dbg !251
  call void @mcslock_acquire(ptr noundef @lock, ptr noundef %17), !dbg !252
  br label %18

18:                                               ; preds = %14, %6
  ret void, !dbg !253
}

; Function Attrs: noinline nounwind optnone uwtable
define internal i1 @mcslock_tryacquire(ptr noundef %0, ptr noundef %1) #0 !dbg !254 {
  %3 = alloca ptr, align 8
  %4 = alloca ptr, align 8
  %5 = alloca ptr, align 8
  store ptr %0, ptr %3, align 8
    #dbg_declare(ptr %3, !258, !DIExpression(), !259)
  store ptr %1, ptr %4, align 8
    #dbg_declare(ptr %4, !260, !DIExpression(), !261)
    #dbg_declare(ptr %5, !262, !DIExpression(), !263)
  %6 = load ptr, ptr %4, align 8, !dbg !264
  %7 = getelementptr inbounds %struct.mcs_node_s, ptr %6, i32 0, i32 0, !dbg !265
  call void @vatomicptr_write_rlx(ptr noundef %7, ptr noundef null), !dbg !266
  %8 = load ptr, ptr %4, align 8, !dbg !267
  %9 = getelementptr inbounds %struct.mcs_node_s, ptr %8, i32 0, i32 1, !dbg !268
  call void @vatomic32_write_rlx(ptr noundef %9, i32 noundef 1), !dbg !269
  %10 = load ptr, ptr %3, align 8, !dbg !270
  %11 = getelementptr inbounds %struct.mcslock_s, ptr %10, i32 0, i32 0, !dbg !271
  %12 = load ptr, ptr %4, align 8, !dbg !272
  %13 = call ptr @vatomicptr_cmpxchg(ptr noundef %11, ptr noundef null, ptr noundef %12), !dbg !273
  store ptr %13, ptr %5, align 8, !dbg !274
  %14 = load ptr, ptr %5, align 8, !dbg !275
  %15 = icmp eq ptr %14, null, !dbg !276
  ret i1 %15, !dbg !277
}

; Function Attrs: noinline nounwind optnone uwtable
define internal void @verification_assume(i1 noundef %0) #0 !dbg !278 {
  %2 = alloca i8, align 1
  %3 = zext i1 %0 to i8
  store i8 %3, ptr %2, align 1
    #dbg_declare(ptr %2, !281, !DIExpression(), !282)
  %4 = load i8, ptr %2, align 1, !dbg !283
  %5 = trunc i8 %4 to i1, !dbg !283
  %6 = zext i1 %5 to i32, !dbg !283
  call void @__VERIFIER_assume(i32 noundef %6), !dbg !284
  ret void, !dbg !285
}

; Function Attrs: noinline nounwind optnone uwtable
define internal void @mcslock_acquire(ptr noundef %0, ptr noundef %1) #0 !dbg !286 {
  %3 = alloca ptr, align 8
  %4 = alloca ptr, align 8
  %5 = alloca ptr, align 8
  store ptr %0, ptr %3, align 8
    #dbg_declare(ptr %3, !289, !DIExpression(), !290)
  store ptr %1, ptr %4, align 8
    #dbg_declare(ptr %4, !291, !DIExpression(), !292)
    #dbg_declare(ptr %5, !293, !DIExpression(), !294)
  %6 = load ptr, ptr %4, align 8, !dbg !295
  %7 = getelementptr inbounds %struct.mcs_node_s, ptr %6, i32 0, i32 0, !dbg !296
  call void @vatomicptr_write_rlx(ptr noundef %7, ptr noundef null), !dbg !297
  %8 = load ptr, ptr %4, align 8, !dbg !298
  %9 = getelementptr inbounds %struct.mcs_node_s, ptr %8, i32 0, i32 1, !dbg !299
  call void @vatomic32_write_rlx(ptr noundef %9, i32 noundef 1), !dbg !300
  %10 = load ptr, ptr %3, align 8, !dbg !301
  %11 = getelementptr inbounds %struct.mcslock_s, ptr %10, i32 0, i32 0, !dbg !302
  %12 = load ptr, ptr %4, align 8, !dbg !303
  %13 = call ptr @vatomicptr_xchg(ptr noundef %11, ptr noundef %12), !dbg !304
  store ptr %13, ptr %5, align 8, !dbg !305
  %14 = load ptr, ptr %5, align 8, !dbg !306
  %15 = icmp ne ptr %14, null, !dbg !306
  br i1 %15, label %16, label %23, !dbg !308

16:                                               ; preds = %2
  %17 = load ptr, ptr %5, align 8, !dbg !309
  %18 = getelementptr inbounds %struct.mcs_node_s, ptr %17, i32 0, i32 0, !dbg !311
  %19 = load ptr, ptr %4, align 8, !dbg !312
  call void @vatomicptr_write_rel(ptr noundef %18, ptr noundef %19), !dbg !313
  %20 = load ptr, ptr %4, align 8, !dbg !314
  %21 = getelementptr inbounds %struct.mcs_node_s, ptr %20, i32 0, i32 1, !dbg !315
  %22 = call i32 @vatomic32_await_eq_acq(ptr noundef %21, i32 noundef 0), !dbg !316
  br label %23, !dbg !317

23:                                               ; preds = %16, %2
  ret void, !dbg !318
}

; Function Attrs: noinline nounwind optnone uwtable
define dso_local void @release(i32 noundef %0) #0 !dbg !319 {
  %2 = alloca i32, align 4
  store i32 %0, ptr %2, align 4
    #dbg_declare(ptr %2, !320, !DIExpression(), !321)
  %3 = load i32, ptr %2, align 4, !dbg !322
  %4 = zext i32 %3 to i64, !dbg !323
  %5 = getelementptr inbounds [3 x %struct.mcs_node_s], ptr @nodes, i64 0, i64 %4, !dbg !323
  call void @mcslock_release(ptr noundef @lock, ptr noundef %5), !dbg !324
  ret void, !dbg !325
}

; Function Attrs: noinline nounwind optnone uwtable
define internal void @mcslock_release(ptr noundef %0, ptr noundef %1) #0 !dbg !326 {
  %3 = alloca ptr, align 8
  %4 = alloca ptr, align 8
  %5 = alloca ptr, align 8
  store ptr %0, ptr %3, align 8
    #dbg_declare(ptr %3, !327, !DIExpression(), !328)
  store ptr %1, ptr %4, align 8
    #dbg_declare(ptr %4, !329, !DIExpression(), !330)
    #dbg_declare(ptr %5, !331, !DIExpression(), !332)
  %6 = load ptr, ptr %4, align 8, !dbg !333
  %7 = getelementptr inbounds %struct.mcs_node_s, ptr %6, i32 0, i32 0, !dbg !335
  %8 = call ptr @vatomicptr_read_rlx(ptr noundef %7), !dbg !336
  %9 = icmp eq ptr %8, null, !dbg !337
  br i1 %9, label %10, label %23, !dbg !338

10:                                               ; preds = %2
  %11 = load ptr, ptr %3, align 8, !dbg !339
  %12 = getelementptr inbounds %struct.mcslock_s, ptr %11, i32 0, i32 0, !dbg !341
  %13 = load ptr, ptr %4, align 8, !dbg !342
  %14 = call ptr @vatomicptr_cmpxchg_rel(ptr noundef %12, ptr noundef %13, ptr noundef null), !dbg !343
  store ptr %14, ptr %5, align 8, !dbg !344
  %15 = load ptr, ptr %5, align 8, !dbg !345
  %16 = load ptr, ptr %4, align 8, !dbg !347
  %17 = icmp eq ptr %15, %16, !dbg !348
  br i1 %17, label %18, label %19, !dbg !349

18:                                               ; preds = %10
  br label %29, !dbg !350

19:                                               ; preds = %10
  %20 = load ptr, ptr %4, align 8, !dbg !352
  %21 = getelementptr inbounds %struct.mcs_node_s, ptr %20, i32 0, i32 0, !dbg !353
  %22 = call ptr @vatomicptr_await_neq_rlx(ptr noundef %21, ptr noundef null), !dbg !354
  br label %23, !dbg !355

23:                                               ; preds = %19, %2
  %24 = load ptr, ptr %4, align 8, !dbg !356
  %25 = getelementptr inbounds %struct.mcs_node_s, ptr %24, i32 0, i32 0, !dbg !357
  %26 = call ptr @vatomicptr_read_acq(ptr noundef %25), !dbg !358
  store ptr %26, ptr %5, align 8, !dbg !359
  %27 = load ptr, ptr %5, align 8, !dbg !360
  %28 = getelementptr inbounds %struct.mcs_node_s, ptr %27, i32 0, i32 1, !dbg !361
  call void @vatomic32_write_rel(ptr noundef %28, i32 noundef 0), !dbg !362
  br label %29, !dbg !363

29:                                               ; preds = %23, %18
  ret void, !dbg !363
}

declare void @__VERIFIER_loop_bound(i32 noundef) #3

; Function Attrs: noinline nounwind optnone uwtable
define internal void @vatomicptr_write_rlx(ptr noundef %0, ptr noundef %1) #0 !dbg !364 {
  %3 = alloca ptr, align 8
  %4 = alloca ptr, align 8
  %5 = alloca ptr, align 8
  store ptr %0, ptr %3, align 8
    #dbg_declare(ptr %3, !369, !DIExpression(), !370)
  store ptr %1, ptr %4, align 8
    #dbg_declare(ptr %4, !371, !DIExpression(), !372)
  call void asm sideeffect "", "~{memory}"() #5, !dbg !373, !srcloc !374
  %6 = load ptr, ptr %3, align 8, !dbg !375
  %7 = getelementptr inbounds %struct.vatomicptr_s, ptr %6, i32 0, i32 0, !dbg !376
  %8 = load ptr, ptr %4, align 8, !dbg !377
  store ptr %8, ptr %5, align 8, !dbg !378
  %9 = load i64, ptr %5, align 8, !dbg !378
  store atomic i64 %9, ptr %7 monotonic, align 8, !dbg !378
  call void asm sideeffect "", "~{memory}"() #5, !dbg !379, !srcloc !380
  ret void, !dbg !381
}

; Function Attrs: noinline nounwind optnone uwtable
define internal void @vatomic32_write_rlx(ptr noundef %0, i32 noundef %1) #0 !dbg !382 {
  %3 = alloca ptr, align 8
  %4 = alloca i32, align 4
  %5 = alloca i32, align 4
  store ptr %0, ptr %3, align 8
    #dbg_declare(ptr %3, !386, !DIExpression(), !387)
  store i32 %1, ptr %4, align 4
    #dbg_declare(ptr %4, !388, !DIExpression(), !389)
  call void asm sideeffect "", "~{memory}"() #5, !dbg !390, !srcloc !391
  %6 = load ptr, ptr %3, align 8, !dbg !392
  %7 = getelementptr inbounds %struct.vatomic32_s, ptr %6, i32 0, i32 0, !dbg !393
  %8 = load i32, ptr %4, align 4, !dbg !394
  store i32 %8, ptr %5, align 4, !dbg !395
  %9 = load i32, ptr %5, align 4, !dbg !395
  store atomic i32 %9, ptr %7 monotonic, align 4, !dbg !395
  call void asm sideeffect "", "~{memory}"() #5, !dbg !396, !srcloc !397
  ret void, !dbg !398
}

; Function Attrs: noinline nounwind optnone uwtable
define internal ptr @vatomicptr_cmpxchg(ptr noundef %0, ptr noundef %1, ptr noundef %2) #0 !dbg !399 {
  %4 = alloca ptr, align 8
  %5 = alloca ptr, align 8
  %6 = alloca ptr, align 8
  %7 = alloca ptr, align 8
  %8 = alloca ptr, align 8
  %9 = alloca i8, align 1
  store ptr %0, ptr %4, align 8
    #dbg_declare(ptr %4, !402, !DIExpression(), !403)
  store ptr %1, ptr %5, align 8
    #dbg_declare(ptr %5, !404, !DIExpression(), !405)
  store ptr %2, ptr %6, align 8
    #dbg_declare(ptr %6, !406, !DIExpression(), !407)
    #dbg_declare(ptr %7, !408, !DIExpression(), !409)
  %10 = load ptr, ptr %5, align 8, !dbg !410
  store ptr %10, ptr %7, align 8, !dbg !409
  call void asm sideeffect "", "~{memory}"() #5, !dbg !411, !srcloc !412
  %11 = load ptr, ptr %4, align 8, !dbg !413
  %12 = getelementptr inbounds %struct.vatomicptr_s, ptr %11, i32 0, i32 0, !dbg !414
  %13 = load ptr, ptr %6, align 8, !dbg !415
  store ptr %13, ptr %8, align 8, !dbg !416
  %14 = load i64, ptr %7, align 8, !dbg !416
  %15 = load i64, ptr %8, align 8, !dbg !416
  %16 = cmpxchg ptr %12, i64 %14, i64 %15 seq_cst seq_cst, align 8, !dbg !416
  %17 = extractvalue { i64, i1 } %16, 0, !dbg !416
  %18 = extractvalue { i64, i1 } %16, 1, !dbg !416
  br i1 %18, label %20, label %19, !dbg !416

19:                                               ; preds = %3
  store i64 %17, ptr %7, align 8, !dbg !416
  br label %20, !dbg !416

20:                                               ; preds = %19, %3
  %21 = zext i1 %18 to i8, !dbg !416
  store i8 %21, ptr %9, align 1, !dbg !416
  %22 = load i8, ptr %9, align 1, !dbg !416
  %23 = trunc i8 %22 to i1, !dbg !416
  call void asm sideeffect "", "~{memory}"() #5, !dbg !417, !srcloc !418
  %24 = load ptr, ptr %7, align 8, !dbg !419
  ret ptr %24, !dbg !420
}

declare void @__VERIFIER_assume(i32 noundef) #3

; Function Attrs: noinline nounwind optnone uwtable
define internal ptr @vatomicptr_xchg(ptr noundef %0, ptr noundef %1) #0 !dbg !421 {
  %3 = alloca ptr, align 8
  %4 = alloca ptr, align 8
  %5 = alloca ptr, align 8
  %6 = alloca ptr, align 8
  %7 = alloca ptr, align 8
  store ptr %0, ptr %3, align 8
    #dbg_declare(ptr %3, !424, !DIExpression(), !425)
  store ptr %1, ptr %4, align 8
    #dbg_declare(ptr %4, !426, !DIExpression(), !427)
  call void asm sideeffect "", "~{memory}"() #5, !dbg !428, !srcloc !429
    #dbg_declare(ptr %5, !430, !DIExpression(), !431)
  %8 = load ptr, ptr %3, align 8, !dbg !432
  %9 = getelementptr inbounds %struct.vatomicptr_s, ptr %8, i32 0, i32 0, !dbg !433
  %10 = load ptr, ptr %4, align 8, !dbg !434
  store ptr %10, ptr %6, align 8, !dbg !435
  %11 = load i64, ptr %6, align 8, !dbg !435
  %12 = atomicrmw xchg ptr %9, i64 %11 seq_cst, align 8, !dbg !435
  store i64 %12, ptr %7, align 8, !dbg !435
  %13 = load ptr, ptr %7, align 8, !dbg !435
  store ptr %13, ptr %5, align 8, !dbg !431
  call void asm sideeffect "", "~{memory}"() #5, !dbg !436, !srcloc !437
  %14 = load ptr, ptr %5, align 8, !dbg !438
  ret ptr %14, !dbg !439
}

; Function Attrs: noinline nounwind optnone uwtable
define internal void @vatomicptr_write_rel(ptr noundef %0, ptr noundef %1) #0 !dbg !440 {
  %3 = alloca ptr, align 8
  %4 = alloca ptr, align 8
  %5 = alloca ptr, align 8
  store ptr %0, ptr %3, align 8
    #dbg_declare(ptr %3, !441, !DIExpression(), !442)
  store ptr %1, ptr %4, align 8
    #dbg_declare(ptr %4, !443, !DIExpression(), !444)
  call void asm sideeffect "", "~{memory}"() #5, !dbg !445, !srcloc !446
  %6 = load ptr, ptr %3, align 8, !dbg !447
  %7 = getelementptr inbounds %struct.vatomicptr_s, ptr %6, i32 0, i32 0, !dbg !448
  %8 = load ptr, ptr %4, align 8, !dbg !449
  store ptr %8, ptr %5, align 8, !dbg !450
  %9 = load i64, ptr %5, align 8, !dbg !450
  store atomic i64 %9, ptr %7 release, align 8, !dbg !450
  call void asm sideeffect "", "~{memory}"() #5, !dbg !451, !srcloc !452
  ret void, !dbg !453
}

; Function Attrs: noinline nounwind optnone uwtable
define internal i32 @vatomic32_await_eq_acq(ptr noundef %0, i32 noundef %1) #0 !dbg !454 {
  %3 = alloca ptr, align 8
  %4 = alloca i32, align 4
  %5 = alloca i32, align 4
  %6 = alloca i32, align 4
  store ptr %0, ptr %3, align 8
    #dbg_declare(ptr %3, !458, !DIExpression(), !459)
  store i32 %1, ptr %4, align 4
    #dbg_declare(ptr %4, !460, !DIExpression(), !461)
    #dbg_declare(ptr %5, !462, !DIExpression(), !463)
  %7 = load i32, ptr %4, align 4, !dbg !464
  store i32 %7, ptr %5, align 4, !dbg !463
    #dbg_declare(ptr %6, !465, !DIExpression(), !466)
  store i32 0, ptr %6, align 4, !dbg !466
  call void @verification_loop_begin(), !dbg !467
  br label %8, !dbg !467

8:                                                ; preds = %22, %2
  call void @verification_spin_start(), !dbg !469
  %9 = load ptr, ptr %3, align 8, !dbg !469
  %10 = call i32 @vatomic32_read_acq(ptr noundef %9), !dbg !469
  store i32 %10, ptr %6, align 4, !dbg !469
  %11 = load i32, ptr %4, align 4, !dbg !469
  %12 = icmp ne i32 %10, %11, !dbg !469
  br i1 %12, label %13, label %14, !dbg !469

13:                                               ; preds = %8
  br label %15, !dbg !469

14:                                               ; preds = %8
  call void @verification_spin_end(i32 noundef 1), !dbg !469
  br label %15, !dbg !469

15:                                               ; preds = %14, %13
  %16 = phi i32 [ 1, %13 ], [ 0, %14 ], !dbg !469
  %17 = icmp ne i32 %16, 0, !dbg !467
  br i1 %17, label %18, label %23, !dbg !467

18:                                               ; preds = %15
  br label %19, !dbg !471

19:                                               ; preds = %18
  br label %20, !dbg !473

20:                                               ; preds = %19
  %21 = load i32, ptr %6, align 4, !dbg !475
  store i32 %21, ptr %5, align 4, !dbg !476
  br label %22, !dbg !477

22:                                               ; preds = %20
  call void @verification_spin_end(i32 noundef 0), !dbg !469
  br label %8, !dbg !469, !llvm.loop !478

23:                                               ; preds = %15
  %24 = load i32, ptr %5, align 4, !dbg !480
  ret i32 %24, !dbg !481
}

; Function Attrs: noinline nounwind optnone uwtable
define internal void @verification_loop_begin() #0 !dbg !482 {
  ret void, !dbg !483
}

; Function Attrs: noinline nounwind optnone uwtable
define internal void @verification_spin_start() #0 !dbg !484 {
  ret void, !dbg !485
}

; Function Attrs: noinline nounwind optnone uwtable
define internal i32 @vatomic32_read_acq(ptr noundef %0) #0 !dbg !486 {
  %2 = alloca ptr, align 8
  %3 = alloca i32, align 4
  %4 = alloca i32, align 4
  store ptr %0, ptr %2, align 8
    #dbg_declare(ptr %2, !489, !DIExpression(), !490)
  call void asm sideeffect "", "~{memory}"() #5, !dbg !491, !srcloc !492
    #dbg_declare(ptr %3, !493, !DIExpression(), !494)
  %5 = load ptr, ptr %2, align 8, !dbg !495
  %6 = getelementptr inbounds %struct.vatomic32_s, ptr %5, i32 0, i32 0, !dbg !496
  %7 = load atomic i32, ptr %6 acquire, align 4, !dbg !497
  store i32 %7, ptr %4, align 4, !dbg !497
  %8 = load i32, ptr %4, align 4, !dbg !497
  store i32 %8, ptr %3, align 4, !dbg !494
  call void asm sideeffect "", "~{memory}"() #5, !dbg !498, !srcloc !499
  %9 = load i32, ptr %3, align 4, !dbg !500
  ret i32 %9, !dbg !501
}

; Function Attrs: noinline nounwind optnone uwtable
define internal void @verification_spin_end(i32 noundef %0) #0 !dbg !502 {
  %2 = alloca i32, align 4
  store i32 %0, ptr %2, align 4
    #dbg_declare(ptr %2, !505, !DIExpression(), !506)
  ret void, !dbg !507
}

; Function Attrs: noinline nounwind optnone uwtable
define internal ptr @vatomicptr_read_rlx(ptr noundef %0) #0 !dbg !508 {
  %2 = alloca ptr, align 8
  %3 = alloca ptr, align 8
  %4 = alloca ptr, align 8
  store ptr %0, ptr %2, align 8
    #dbg_declare(ptr %2, !511, !DIExpression(), !512)
  call void asm sideeffect "", "~{memory}"() #5, !dbg !513, !srcloc !514
    #dbg_declare(ptr %3, !515, !DIExpression(), !516)
  %5 = load ptr, ptr %2, align 8, !dbg !517
  %6 = getelementptr inbounds %struct.vatomicptr_s, ptr %5, i32 0, i32 0, !dbg !518
  %7 = load atomic i64, ptr %6 monotonic, align 8, !dbg !519
  store i64 %7, ptr %4, align 8, !dbg !519
  %8 = load ptr, ptr %4, align 8, !dbg !519
  store ptr %8, ptr %3, align 8, !dbg !516
  call void asm sideeffect "", "~{memory}"() #5, !dbg !520, !srcloc !521
  %9 = load ptr, ptr %3, align 8, !dbg !522
  ret ptr %9, !dbg !523
}

; Function Attrs: noinline nounwind optnone uwtable
define internal ptr @vatomicptr_cmpxchg_rel(ptr noundef %0, ptr noundef %1, ptr noundef %2) #0 !dbg !524 {
  %4 = alloca ptr, align 8
  %5 = alloca ptr, align 8
  %6 = alloca ptr, align 8
  %7 = alloca ptr, align 8
  %8 = alloca ptr, align 8
  %9 = alloca i8, align 1
  store ptr %0, ptr %4, align 8
    #dbg_declare(ptr %4, !525, !DIExpression(), !526)
  store ptr %1, ptr %5, align 8
    #dbg_declare(ptr %5, !527, !DIExpression(), !528)
  store ptr %2, ptr %6, align 8
    #dbg_declare(ptr %6, !529, !DIExpression(), !530)
    #dbg_declare(ptr %7, !531, !DIExpression(), !532)
  %10 = load ptr, ptr %5, align 8, !dbg !533
  store ptr %10, ptr %7, align 8, !dbg !532
  call void asm sideeffect "", "~{memory}"() #5, !dbg !534, !srcloc !535
  %11 = load ptr, ptr %4, align 8, !dbg !536
  %12 = getelementptr inbounds %struct.vatomicptr_s, ptr %11, i32 0, i32 0, !dbg !537
  %13 = load ptr, ptr %6, align 8, !dbg !538
  store ptr %13, ptr %8, align 8, !dbg !539
  %14 = load i64, ptr %7, align 8, !dbg !539
  %15 = load i64, ptr %8, align 8, !dbg !539
  %16 = cmpxchg ptr %12, i64 %14, i64 %15 release monotonic, align 8, !dbg !539
  %17 = extractvalue { i64, i1 } %16, 0, !dbg !539
  %18 = extractvalue { i64, i1 } %16, 1, !dbg !539
  br i1 %18, label %20, label %19, !dbg !539

19:                                               ; preds = %3
  store i64 %17, ptr %7, align 8, !dbg !539
  br label %20, !dbg !539

20:                                               ; preds = %19, %3
  %21 = zext i1 %18 to i8, !dbg !539
  store i8 %21, ptr %9, align 1, !dbg !539
  %22 = load i8, ptr %9, align 1, !dbg !539
  %23 = trunc i8 %22 to i1, !dbg !539
  call void asm sideeffect "", "~{memory}"() #5, !dbg !540, !srcloc !541
  %24 = load ptr, ptr %7, align 8, !dbg !542
  ret ptr %24, !dbg !543
}

; Function Attrs: noinline nounwind optnone uwtable
define internal ptr @vatomicptr_await_neq_rlx(ptr noundef %0, ptr noundef %1) #0 !dbg !544 {
  %3 = alloca ptr, align 8
  %4 = alloca ptr, align 8
  %5 = alloca ptr, align 8
  store ptr %0, ptr %3, align 8
    #dbg_declare(ptr %3, !545, !DIExpression(), !546)
  store ptr %1, ptr %4, align 8
    #dbg_declare(ptr %4, !547, !DIExpression(), !548)
    #dbg_declare(ptr %5, !549, !DIExpression(), !550)
  store ptr null, ptr %5, align 8, !dbg !550
  call void @verification_loop_begin(), !dbg !551
  br label %6, !dbg !551

6:                                                ; preds = %20, %2
  call void @verification_spin_start(), !dbg !553
  %7 = load ptr, ptr %3, align 8, !dbg !553
  %8 = call ptr @vatomicptr_read_rlx(ptr noundef %7), !dbg !553
  store ptr %8, ptr %5, align 8, !dbg !553
  %9 = load ptr, ptr %5, align 8, !dbg !553
  %10 = load ptr, ptr %4, align 8, !dbg !553
  %11 = icmp eq ptr %9, %10, !dbg !553
  br i1 %11, label %12, label %13, !dbg !553

12:                                               ; preds = %6
  br label %14, !dbg !553

13:                                               ; preds = %6
  call void @verification_spin_end(i32 noundef 1), !dbg !553
  br label %14, !dbg !553

14:                                               ; preds = %13, %12
  %15 = phi i32 [ 1, %12 ], [ 0, %13 ], !dbg !553
  %16 = icmp ne i32 %15, 0, !dbg !551
  br i1 %16, label %17, label %21, !dbg !551

17:                                               ; preds = %14
  br label %18, !dbg !555

18:                                               ; preds = %17
  br label %19, !dbg !557

19:                                               ; preds = %18
  br label %20, !dbg !559

20:                                               ; preds = %19
  call void @verification_spin_end(i32 noundef 0), !dbg !553
  br label %6, !dbg !553, !llvm.loop !560

21:                                               ; preds = %14
  %22 = load ptr, ptr %5, align 8, !dbg !562
  ret ptr %22, !dbg !563
}

; Function Attrs: noinline nounwind optnone uwtable
define internal ptr @vatomicptr_read_acq(ptr noundef %0) #0 !dbg !564 {
  %2 = alloca ptr, align 8
  %3 = alloca ptr, align 8
  %4 = alloca ptr, align 8
  store ptr %0, ptr %2, align 8
    #dbg_declare(ptr %2, !565, !DIExpression(), !566)
  call void asm sideeffect "", "~{memory}"() #5, !dbg !567, !srcloc !568
    #dbg_declare(ptr %3, !569, !DIExpression(), !570)
  %5 = load ptr, ptr %2, align 8, !dbg !571
  %6 = getelementptr inbounds %struct.vatomicptr_s, ptr %5, i32 0, i32 0, !dbg !572
  %7 = load atomic i64, ptr %6 acquire, align 8, !dbg !573
  store i64 %7, ptr %4, align 8, !dbg !573
  %8 = load ptr, ptr %4, align 8, !dbg !573
  store ptr %8, ptr %3, align 8, !dbg !570
  call void asm sideeffect "", "~{memory}"() #5, !dbg !574, !srcloc !575
  %9 = load ptr, ptr %3, align 8, !dbg !576
  ret ptr %9, !dbg !577
}

; Function Attrs: noinline nounwind optnone uwtable
define internal void @vatomic32_write_rel(ptr noundef %0, i32 noundef %1) #0 !dbg !578 {
  %3 = alloca ptr, align 8
  %4 = alloca i32, align 4
  %5 = alloca i32, align 4
  store ptr %0, ptr %3, align 8
    #dbg_declare(ptr %3, !579, !DIExpression(), !580)
  store i32 %1, ptr %4, align 4
    #dbg_declare(ptr %4, !581, !DIExpression(), !582)
  call void asm sideeffect "", "~{memory}"() #5, !dbg !583, !srcloc !584
  %6 = load ptr, ptr %3, align 8, !dbg !585
  %7 = getelementptr inbounds %struct.vatomic32_s, ptr %6, i32 0, i32 0, !dbg !586
  %8 = load i32, ptr %4, align 4, !dbg !587
  store i32 %8, ptr %5, align 4, !dbg !588
  %9 = load i32, ptr %5, align 4, !dbg !588
  store atomic i32 %9, ptr %7 release, align 4, !dbg !588
  call void asm sideeffect "", "~{memory}"() #5, !dbg !589, !srcloc !590
  ret void, !dbg !591
}

attributes #0 = { noinline nounwind optnone uwtable "frame-pointer"="non-leaf" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="generic" "target-features"="+fp-armv8,+neon,+v8a,-fmv" }
attributes #1 = { cold noreturn nounwind "frame-pointer"="non-leaf" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="generic" "target-features"="+fp-armv8,+neon,+v8a,-fmv" }
attributes #2 = { nounwind "frame-pointer"="non-leaf" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="generic" "target-features"="+fp-armv8,+neon,+v8a,-fmv" }
attributes #3 = { "frame-pointer"="non-leaf" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="generic" "target-features"="+fp-armv8,+neon,+v8a,-fmv" }
attributes #4 = { cold noreturn nounwind }
attributes #5 = { nounwind }

!llvm.dbg.cu = !{!2}
!llvm.module.flags = !{!69, !70, !71, !72, !73, !74, !75}
!llvm.ident = !{!76}

!0 = !DIGlobalVariableExpression(var: !1, expr: !DIExpression())
!1 = distinct !DIGlobalVariable(name: "g_cs_x", scope: !2, file: !36, line: 88, type: !27, isLocal: true, isDefinition: true)
!2 = distinct !DICompileUnit(language: DW_LANG_C11, file: !3, producer: "Debian clang version 19.1.7 (3+b1)", isOptimized: false, runtimeVersion: 0, emissionKind: FullDebug, retainedTypes: !4, globals: !33, splitDebugInlining: false, nameTableKind: None)
!3 = !DIFile(filename: "/opt/libvsync/test/spinlock/mcslock.c", directory: "/opt/dat3m", checksumkind: CSK_MD5, checksum: "c395d8a605acff48c69723a894774b3e")
!4 = !{!5, !6, !11, !27}
!5 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: null, size: 64)
!6 = !DIDerivedType(tag: DW_TAG_typedef, name: "vuintptr_t", file: !7, line: 37, baseType: !8)
!7 = !DIFile(filename: "libvsync/include/vsync/vtypes.h", directory: "/opt", checksumkind: CSK_MD5, checksum: "aaa1f2b109e421984c5d277d9f20f032")
!8 = !DIDerivedType(tag: DW_TAG_typedef, name: "uintptr_t", file: !9, line: 79, baseType: !10)
!9 = !DIFile(filename: "/usr/aarch64-linux-gnu/include/stdint.h", directory: "", checksumkind: CSK_MD5, checksum: "a010b332c1b55b6d664dc31f0502baaf")
!10 = !DIBasicType(name: "unsigned long", size: 64, encoding: DW_ATE_unsigned)
!11 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !12, size: 64)
!12 = !DIDerivedType(tag: DW_TAG_typedef, name: "mcs_node_t", file: !13, line: 35, baseType: !14)
!13 = !DIFile(filename: "libvsync/include/vsync/spinlock/mcslock.h", directory: "/opt", checksumkind: CSK_MD5, checksum: "9d99c35ff9bf408394d7b0e7228e6dd0")
!14 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "mcs_node_s", file: !13, line: 32, size: 128, elements: !15)
!15 = !{!16, !22}
!16 = !DIDerivedType(tag: DW_TAG_member, name: "next", scope: !14, file: !13, line: 33, baseType: !17, size: 64, align: 64)
!17 = !DIDerivedType(tag: DW_TAG_typedef, name: "vatomicptr_t", file: !18, line: 45, baseType: !19)
!18 = !DIFile(filename: "libvsync/include/vsync/atomic/internal/types.h", directory: "/opt", checksumkind: CSK_MD5, checksum: "4649bfff29481cecec17d9044409fd19")
!19 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "vatomicptr_s", file: !18, line: 43, size: 64, align: 64, elements: !20)
!20 = !{!21}
!21 = !DIDerivedType(tag: DW_TAG_member, name: "_v", scope: !19, file: !18, line: 44, baseType: !5, size: 64)
!22 = !DIDerivedType(tag: DW_TAG_member, name: "locked", scope: !14, file: !13, line: 34, baseType: !23, size: 32, align: 32, offset: 64)
!23 = !DIDerivedType(tag: DW_TAG_typedef, name: "vatomic32_t", file: !18, line: 35, baseType: !24)
!24 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "vatomic32_s", file: !18, line: 33, size: 32, align: 32, elements: !25)
!25 = !{!26}
!26 = !DIDerivedType(tag: DW_TAG_member, name: "_v", scope: !24, file: !18, line: 34, baseType: !27, size: 32)
!27 = !DIDerivedType(tag: DW_TAG_typedef, name: "vuint32_t", file: !7, line: 35, baseType: !28)
!28 = !DIDerivedType(tag: DW_TAG_typedef, name: "uint32_t", file: !29, line: 26, baseType: !30)
!29 = !DIFile(filename: "/usr/aarch64-linux-gnu/include/bits/stdint-uintn.h", directory: "", checksumkind: CSK_MD5, checksum: "006a4d9ce94ea5734db820ef3fdd4790")
!30 = !DIDerivedType(tag: DW_TAG_typedef, name: "__uint32_t", file: !31, line: 42, baseType: !32)
!31 = !DIFile(filename: "/usr/aarch64-linux-gnu/include/bits/types.h", directory: "", checksumkind: CSK_MD5, checksum: "0737a53e1b85eab0e0ba9675962d13f4")
!32 = !DIBasicType(name: "unsigned int", size: 32, encoding: DW_ATE_unsigned)
!33 = !{!34, !41, !46, !50, !55, !62, !0, !67}
!34 = !DIGlobalVariableExpression(var: !35, expr: !DIExpression())
!35 = distinct !DIGlobalVariable(scope: null, file: !36, line: 100, type: !37, isLocal: true, isDefinition: true)
!36 = !DIFile(filename: "libvsync/include/test/boilerplate/lock.h", directory: "/opt", checksumkind: CSK_MD5, checksum: "d689a6987f72148dad99548d545cde0a")
!37 = !DICompositeType(tag: DW_TAG_array_type, baseType: !38, size: 136, elements: !39)
!38 = !DIBasicType(name: "char", size: 8, encoding: DW_ATE_unsigned_char)
!39 = !{!40}
!40 = !DISubrange(count: 17)
!41 = !DIGlobalVariableExpression(var: !42, expr: !DIExpression())
!42 = distinct !DIGlobalVariable(scope: null, file: !36, line: 100, type: !43, isLocal: true, isDefinition: true)
!43 = !DICompositeType(tag: DW_TAG_array_type, baseType: !38, size: 368, elements: !44)
!44 = !{!45}
!45 = !DISubrange(count: 46)
!46 = !DIGlobalVariableExpression(var: !47, expr: !DIExpression())
!47 = distinct !DIGlobalVariable(scope: null, file: !36, line: 100, type: !48, isLocal: true, isDefinition: true)
!48 = !DICompositeType(tag: DW_TAG_array_type, baseType: !49, size: 136, elements: !39)
!49 = !DIDerivedType(tag: DW_TAG_const_type, baseType: !38)
!50 = !DIGlobalVariableExpression(var: !51, expr: !DIExpression())
!51 = distinct !DIGlobalVariable(scope: null, file: !36, line: 101, type: !52, isLocal: true, isDefinition: true)
!52 = !DICompositeType(tag: DW_TAG_array_type, baseType: !38, size: 176, elements: !53)
!53 = !{!54}
!54 = !DISubrange(count: 22)
!55 = !DIGlobalVariableExpression(var: !56, expr: !DIExpression())
!56 = distinct !DIGlobalVariable(name: "lock", scope: !2, file: !57, line: 11, type: !58, isLocal: false, isDefinition: true)
!57 = !DIFile(filename: "libvsync/test/spinlock/mcslock.c", directory: "/opt", checksumkind: CSK_MD5, checksum: "c395d8a605acff48c69723a894774b3e")
!58 = !DIDerivedType(tag: DW_TAG_typedef, name: "mcslock_t", file: !13, line: 40, baseType: !59)
!59 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "mcslock_s", file: !13, line: 38, size: 64, elements: !60)
!60 = !{!61}
!61 = !DIDerivedType(tag: DW_TAG_member, name: "tail", scope: !59, file: !13, line: 39, baseType: !17, size: 64, align: 64)
!62 = !DIGlobalVariableExpression(var: !63, expr: !DIExpression())
!63 = distinct !DIGlobalVariable(name: "nodes", scope: !2, file: !57, line: 12, type: !64, isLocal: false, isDefinition: true)
!64 = !DICompositeType(tag: DW_TAG_array_type, baseType: !14, size: 384, elements: !65)
!65 = !{!66}
!66 = !DISubrange(count: 3)
!67 = !DIGlobalVariableExpression(var: !68, expr: !DIExpression())
!68 = distinct !DIGlobalVariable(name: "g_cs_y", scope: !2, file: !36, line: 89, type: !27, isLocal: true, isDefinition: true)
!69 = !{i32 7, !"Dwarf Version", i32 5}
!70 = !{i32 2, !"Debug Info Version", i32 3}
!71 = !{i32 1, !"wchar_size", i32 4}
!72 = !{i32 8, !"PIC Level", i32 2}
!73 = !{i32 7, !"PIE Level", i32 2}
!74 = !{i32 7, !"uwtable", i32 2}
!75 = !{i32 7, !"frame-pointer", i32 1}
!76 = !{!"Debian clang version 19.1.7 (3+b1)"}
!77 = distinct !DISubprogram(name: "init", scope: !36, file: !36, line: 56, type: !78, scopeLine: 57, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !2)
!78 = !DISubroutineType(types: !79)
!79 = !{null}
!80 = !DILocation(line: 58, column: 1, scope: !77)
!81 = distinct !DISubprogram(name: "post", scope: !36, file: !36, line: 65, type: !78, scopeLine: 66, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !2)
!82 = !DILocation(line: 67, column: 1, scope: !81)
!83 = distinct !DISubprogram(name: "fini", scope: !36, file: !36, line: 74, type: !78, scopeLine: 75, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !2)
!84 = !DILocation(line: 76, column: 1, scope: !83)
!85 = distinct !DISubprogram(name: "cs", scope: !36, file: !36, line: 92, type: !78, scopeLine: 93, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !2)
!86 = !DILocation(line: 94, column: 11, scope: !85)
!87 = !DILocation(line: 95, column: 11, scope: !85)
!88 = !DILocation(line: 96, column: 1, scope: !85)
!89 = distinct !DISubprogram(name: "check", scope: !36, file: !36, line: 98, type: !78, scopeLine: 99, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !2)
!90 = !DILocation(line: 100, column: 5, scope: !91)
!91 = distinct !DILexicalBlock(scope: !92, file: !36, line: 100, column: 5)
!92 = distinct !DILexicalBlock(scope: !89, file: !36, line: 100, column: 5)
!93 = !DILocation(line: 100, column: 5, scope: !92)
!94 = !DILocation(line: 101, column: 5, scope: !95)
!95 = distinct !DILexicalBlock(scope: !96, file: !36, line: 101, column: 5)
!96 = distinct !DILexicalBlock(scope: !89, file: !36, line: 101, column: 5)
!97 = !DILocation(line: 101, column: 5, scope: !96)
!98 = !DILocation(line: 102, column: 1, scope: !89)
!99 = distinct !DISubprogram(name: "main", scope: !36, file: !36, line: 137, type: !100, scopeLine: 138, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !2, retainedNodes: !103)
!100 = !DISubroutineType(types: !101)
!101 = !{!102}
!102 = !DIBasicType(name: "int", size: 32, encoding: DW_ATE_signed)
!103 = !{}
!104 = !DILocalVariable(name: "t", scope: !99, file: !36, line: 139, type: !105)
!105 = !DICompositeType(tag: DW_TAG_array_type, baseType: !106, size: 192, elements: !65)
!106 = !DIDerivedType(tag: DW_TAG_typedef, name: "pthread_t", file: !107, line: 27, baseType: !10)
!107 = !DIFile(filename: "/usr/aarch64-linux-gnu/include/bits/pthreadtypes.h", directory: "", checksumkind: CSK_MD5, checksum: "8e06fe5d0f3f3d4ee6a7a8929dd2b809")
!108 = !DILocation(line: 139, column: 15, scope: !99)
!109 = !DILocation(line: 147, column: 5, scope: !99)
!110 = !DILocation(line: 149, column: 5, scope: !99)
!111 = !DILocalVariable(name: "i", scope: !112, file: !36, line: 150, type: !6)
!112 = distinct !DILexicalBlock(scope: !99, file: !36, line: 150, column: 5)
!113 = !DILocation(line: 150, column: 21, scope: !112)
!114 = !DILocation(line: 150, column: 10, scope: !112)
!115 = !DILocation(line: 150, column: 28, scope: !116)
!116 = distinct !DILexicalBlock(scope: !112, file: !36, line: 150, column: 5)
!117 = !DILocation(line: 150, column: 30, scope: !116)
!118 = !DILocation(line: 150, column: 5, scope: !112)
!119 = !DILocation(line: 151, column: 33, scope: !120)
!120 = distinct !DILexicalBlock(scope: !116, file: !36, line: 150, column: 47)
!121 = !DILocation(line: 151, column: 31, scope: !120)
!122 = !DILocation(line: 151, column: 53, scope: !120)
!123 = !DILocation(line: 151, column: 45, scope: !120)
!124 = !DILocation(line: 151, column: 15, scope: !120)
!125 = !DILocation(line: 152, column: 5, scope: !120)
!126 = !DILocation(line: 150, column: 43, scope: !116)
!127 = !DILocation(line: 150, column: 5, scope: !116)
!128 = distinct !{!128, !118, !129, !130}
!129 = !DILocation(line: 152, column: 5, scope: !112)
!130 = !{!"llvm.loop.mustprogress"}
!131 = !DILocation(line: 154, column: 5, scope: !99)
!132 = !DILocation(line: 156, column: 5, scope: !99)
!133 = !DILocalVariable(name: "i", scope: !134, file: !36, line: 157, type: !6)
!134 = distinct !DILexicalBlock(scope: !99, file: !36, line: 157, column: 5)
!135 = !DILocation(line: 157, column: 21, scope: !134)
!136 = !DILocation(line: 157, column: 10, scope: !134)
!137 = !DILocation(line: 157, column: 28, scope: !138)
!138 = distinct !DILexicalBlock(scope: !134, file: !36, line: 157, column: 5)
!139 = !DILocation(line: 157, column: 30, scope: !138)
!140 = !DILocation(line: 157, column: 5, scope: !134)
!141 = !DILocation(line: 158, column: 30, scope: !142)
!142 = distinct !DILexicalBlock(scope: !138, file: !36, line: 157, column: 47)
!143 = !DILocation(line: 158, column: 28, scope: !142)
!144 = !DILocation(line: 158, column: 15, scope: !142)
!145 = !DILocation(line: 159, column: 5, scope: !142)
!146 = !DILocation(line: 157, column: 43, scope: !138)
!147 = !DILocation(line: 157, column: 5, scope: !138)
!148 = distinct !{!148, !140, !149, !130}
!149 = !DILocation(line: 159, column: 5, scope: !134)
!150 = !DILocation(line: 166, column: 5, scope: !99)
!151 = !DILocation(line: 167, column: 5, scope: !99)
!152 = !DILocation(line: 169, column: 5, scope: !99)
!153 = distinct !DISubprogram(name: "verification_loop_bound", scope: !154, file: !154, line: 79, type: !155, scopeLine: 80, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2, retainedNodes: !103)
!154 = !DIFile(filename: "libvsync/include/vsync/common/verify.h", directory: "/opt", checksumkind: CSK_MD5, checksum: "692d84b0ec631f75349f61ab8937035c")
!155 = !DISubroutineType(types: !156)
!156 = !{null, !27}
!157 = !DILocalVariable(name: "bound", arg: 1, scope: !153, file: !154, line: 79, type: !27)
!158 = !DILocation(line: 79, column: 35, scope: !153)
!159 = !DILocation(line: 81, column: 27, scope: !153)
!160 = !DILocation(line: 81, column: 5, scope: !153)
!161 = !DILocation(line: 82, column: 1, scope: !153)
!162 = distinct !DISubprogram(name: "run", scope: !36, file: !36, line: 112, type: !163, scopeLine: 113, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2, retainedNodes: !103)
!163 = !DISubroutineType(types: !164)
!164 = !{!5, !5}
!165 = !DILocalVariable(name: "arg", arg: 1, scope: !162, file: !36, line: 112, type: !5)
!166 = !DILocation(line: 112, column: 11, scope: !162)
!167 = !DILocalVariable(name: "tid", scope: !162, file: !36, line: 114, type: !27)
!168 = !DILocation(line: 114, column: 15, scope: !162)
!169 = !DILocation(line: 114, column: 33, scope: !162)
!170 = !DILocation(line: 114, column: 21, scope: !162)
!171 = !DILocation(line: 118, column: 5, scope: !162)
!172 = !DILocalVariable(name: "i", scope: !173, file: !36, line: 119, type: !102)
!173 = distinct !DILexicalBlock(scope: !162, file: !36, line: 119, column: 5)
!174 = !DILocation(line: 119, column: 14, scope: !173)
!175 = !DILocation(line: 119, column: 10, scope: !173)
!176 = !DILocation(line: 119, column: 21, scope: !177)
!177 = distinct !DILexicalBlock(scope: !173, file: !36, line: 119, column: 5)
!178 = !DILocation(line: 119, column: 23, scope: !177)
!179 = !DILocation(line: 119, column: 28, scope: !177)
!180 = !DILocation(line: 119, column: 31, scope: !177)
!181 = !DILocation(line: 0, scope: !177)
!182 = !DILocation(line: 119, column: 5, scope: !173)
!183 = !DILocation(line: 123, column: 9, scope: !184)
!184 = distinct !DILexicalBlock(scope: !177, file: !36, line: 119, column: 63)
!185 = !DILocalVariable(name: "j", scope: !186, file: !36, line: 124, type: !102)
!186 = distinct !DILexicalBlock(scope: !184, file: !36, line: 124, column: 9)
!187 = !DILocation(line: 124, column: 18, scope: !186)
!188 = !DILocation(line: 124, column: 14, scope: !186)
!189 = !DILocation(line: 124, column: 25, scope: !190)
!190 = distinct !DILexicalBlock(scope: !186, file: !36, line: 124, column: 9)
!191 = !DILocation(line: 124, column: 27, scope: !190)
!192 = !DILocation(line: 124, column: 32, scope: !190)
!193 = !DILocation(line: 124, column: 35, scope: !190)
!194 = !DILocation(line: 0, scope: !190)
!195 = !DILocation(line: 124, column: 9, scope: !186)
!196 = !DILocation(line: 125, column: 21, scope: !197)
!197 = distinct !DILexicalBlock(scope: !190, file: !36, line: 124, column: 67)
!198 = !DILocation(line: 125, column: 13, scope: !197)
!199 = !DILocation(line: 126, column: 13, scope: !197)
!200 = !DILocation(line: 127, column: 9, scope: !197)
!201 = !DILocation(line: 124, column: 63, scope: !190)
!202 = !DILocation(line: 124, column: 9, scope: !190)
!203 = distinct !{!203, !195, !204, !130}
!204 = !DILocation(line: 127, column: 9, scope: !186)
!205 = !DILocation(line: 128, column: 9, scope: !184)
!206 = !DILocalVariable(name: "j", scope: !207, file: !36, line: 129, type: !102)
!207 = distinct !DILexicalBlock(scope: !184, file: !36, line: 129, column: 9)
!208 = !DILocation(line: 129, column: 18, scope: !207)
!209 = !DILocation(line: 129, column: 14, scope: !207)
!210 = !DILocation(line: 129, column: 25, scope: !211)
!211 = distinct !DILexicalBlock(scope: !207, file: !36, line: 129, column: 9)
!212 = !DILocation(line: 129, column: 27, scope: !211)
!213 = !DILocation(line: 129, column: 32, scope: !211)
!214 = !DILocation(line: 129, column: 35, scope: !211)
!215 = !DILocation(line: 0, scope: !211)
!216 = !DILocation(line: 129, column: 9, scope: !207)
!217 = !DILocation(line: 130, column: 21, scope: !218)
!218 = distinct !DILexicalBlock(scope: !211, file: !36, line: 129, column: 67)
!219 = !DILocation(line: 130, column: 13, scope: !218)
!220 = !DILocation(line: 131, column: 9, scope: !218)
!221 = !DILocation(line: 129, column: 63, scope: !211)
!222 = !DILocation(line: 129, column: 9, scope: !211)
!223 = distinct !{!223, !216, !224, !130}
!224 = !DILocation(line: 131, column: 9, scope: !207)
!225 = !DILocation(line: 132, column: 5, scope: !184)
!226 = !DILocation(line: 119, column: 59, scope: !177)
!227 = !DILocation(line: 119, column: 5, scope: !177)
!228 = distinct !{!228, !182, !229, !130}
!229 = !DILocation(line: 132, column: 5, scope: !173)
!230 = !DILocation(line: 133, column: 5, scope: !162)
!231 = distinct !DISubprogram(name: "acquire", scope: !57, file: !57, line: 15, type: !155, scopeLine: 16, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !2, retainedNodes: !103)
!232 = !DILocalVariable(name: "tid", arg: 1, scope: !231, file: !57, line: 15, type: !27)
!233 = !DILocation(line: 15, column: 19, scope: !231)
!234 = !DILocation(line: 17, column: 9, scope: !235)
!235 = distinct !DILexicalBlock(scope: !231, file: !57, line: 17, column: 9)
!236 = !DILocation(line: 17, column: 13, scope: !235)
!237 = !DILocation(line: 17, column: 9, scope: !231)
!238 = !DILocalVariable(name: "acquired", scope: !239, file: !57, line: 19, type: !240)
!239 = distinct !DILexicalBlock(scope: !235, file: !57, line: 17, column: 30)
!240 = !DIDerivedType(tag: DW_TAG_typedef, name: "vbool_t", file: !7, line: 44, baseType: !241)
!241 = !DIBasicType(name: "_Bool", size: 8, encoding: DW_ATE_boolean)
!242 = !DILocation(line: 19, column: 17, scope: !239)
!243 = !DILocation(line: 19, column: 61, scope: !239)
!244 = !DILocation(line: 19, column: 55, scope: !239)
!245 = !DILocation(line: 19, column: 28, scope: !239)
!246 = !DILocation(line: 20, column: 29, scope: !239)
!247 = !DILocation(line: 20, column: 9, scope: !239)
!248 = !DILocation(line: 24, column: 5, scope: !239)
!249 = !DILocation(line: 25, column: 39, scope: !250)
!250 = distinct !DILexicalBlock(scope: !235, file: !57, line: 24, column: 12)
!251 = !DILocation(line: 25, column: 33, scope: !250)
!252 = !DILocation(line: 25, column: 9, scope: !250)
!253 = !DILocation(line: 27, column: 1, scope: !231)
!254 = distinct !DISubprogram(name: "mcslock_tryacquire", scope: !13, file: !13, line: 70, type: !255, scopeLine: 71, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2, retainedNodes: !103)
!255 = !DISubroutineType(types: !256)
!256 = !{!240, !257, !11}
!257 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !58, size: 64)
!258 = !DILocalVariable(name: "l", arg: 1, scope: !254, file: !13, line: 70, type: !257)
!259 = !DILocation(line: 70, column: 31, scope: !254)
!260 = !DILocalVariable(name: "node", arg: 2, scope: !254, file: !13, line: 70, type: !11)
!261 = !DILocation(line: 70, column: 46, scope: !254)
!262 = !DILocalVariable(name: "pred", scope: !254, file: !13, line: 72, type: !11)
!263 = !DILocation(line: 72, column: 17, scope: !254)
!264 = !DILocation(line: 74, column: 27, scope: !254)
!265 = !DILocation(line: 74, column: 33, scope: !254)
!266 = !DILocation(line: 74, column: 5, scope: !254)
!267 = !DILocation(line: 75, column: 26, scope: !254)
!268 = !DILocation(line: 75, column: 32, scope: !254)
!269 = !DILocation(line: 75, column: 5, scope: !254)
!270 = !DILocation(line: 77, column: 46, scope: !254)
!271 = !DILocation(line: 77, column: 49, scope: !254)
!272 = !DILocation(line: 77, column: 61, scope: !254)
!273 = !DILocation(line: 77, column: 26, scope: !254)
!274 = !DILocation(line: 77, column: 10, scope: !254)
!275 = !DILocation(line: 79, column: 12, scope: !254)
!276 = !DILocation(line: 79, column: 17, scope: !254)
!277 = !DILocation(line: 79, column: 5, scope: !254)
!278 = distinct !DISubprogram(name: "verification_assume", scope: !154, file: !154, line: 23, type: !279, scopeLine: 24, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2, retainedNodes: !103)
!279 = !DISubroutineType(types: !280)
!280 = !{null, !240}
!281 = !DILocalVariable(name: "cond", arg: 1, scope: !278, file: !154, line: 23, type: !240)
!282 = !DILocation(line: 23, column: 29, scope: !278)
!283 = !DILocation(line: 25, column: 23, scope: !278)
!284 = !DILocation(line: 25, column: 5, scope: !278)
!285 = !DILocation(line: 26, column: 1, scope: !278)
!286 = distinct !DISubprogram(name: "mcslock_acquire", scope: !13, file: !13, line: 89, type: !287, scopeLine: 90, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2, retainedNodes: !103)
!287 = !DISubroutineType(types: !288)
!288 = !{null, !257, !11}
!289 = !DILocalVariable(name: "l", arg: 1, scope: !286, file: !13, line: 89, type: !257)
!290 = !DILocation(line: 89, column: 28, scope: !286)
!291 = !DILocalVariable(name: "node", arg: 2, scope: !286, file: !13, line: 89, type: !11)
!292 = !DILocation(line: 89, column: 43, scope: !286)
!293 = !DILocalVariable(name: "pred", scope: !286, file: !13, line: 91, type: !11)
!294 = !DILocation(line: 91, column: 17, scope: !286)
!295 = !DILocation(line: 93, column: 27, scope: !286)
!296 = !DILocation(line: 93, column: 33, scope: !286)
!297 = !DILocation(line: 93, column: 5, scope: !286)
!298 = !DILocation(line: 94, column: 26, scope: !286)
!299 = !DILocation(line: 94, column: 32, scope: !286)
!300 = !DILocation(line: 94, column: 5, scope: !286)
!301 = !DILocation(line: 96, column: 43, scope: !286)
!302 = !DILocation(line: 96, column: 46, scope: !286)
!303 = !DILocation(line: 96, column: 52, scope: !286)
!304 = !DILocation(line: 96, column: 26, scope: !286)
!305 = !DILocation(line: 96, column: 10, scope: !286)
!306 = !DILocation(line: 97, column: 9, scope: !307)
!307 = distinct !DILexicalBlock(scope: !286, file: !13, line: 97, column: 9)
!308 = !DILocation(line: 97, column: 9, scope: !286)
!309 = !DILocation(line: 98, column: 31, scope: !310)
!310 = distinct !DILexicalBlock(scope: !307, file: !13, line: 97, column: 15)
!311 = !DILocation(line: 98, column: 37, scope: !310)
!312 = !DILocation(line: 98, column: 43, scope: !310)
!313 = !DILocation(line: 98, column: 9, scope: !310)
!314 = !DILocation(line: 99, column: 33, scope: !310)
!315 = !DILocation(line: 99, column: 39, scope: !310)
!316 = !DILocation(line: 99, column: 9, scope: !310)
!317 = !DILocation(line: 100, column: 5, scope: !310)
!318 = !DILocation(line: 101, column: 1, scope: !286)
!319 = distinct !DISubprogram(name: "release", scope: !57, file: !57, line: 30, type: !155, scopeLine: 31, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !2, retainedNodes: !103)
!320 = !DILocalVariable(name: "tid", arg: 1, scope: !319, file: !57, line: 30, type: !27)
!321 = !DILocation(line: 30, column: 19, scope: !319)
!322 = !DILocation(line: 32, column: 35, scope: !319)
!323 = !DILocation(line: 32, column: 29, scope: !319)
!324 = !DILocation(line: 32, column: 5, scope: !319)
!325 = !DILocation(line: 33, column: 1, scope: !319)
!326 = distinct !DISubprogram(name: "mcslock_release", scope: !13, file: !13, line: 110, type: !287, scopeLine: 111, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2, retainedNodes: !103)
!327 = !DILocalVariable(name: "l", arg: 1, scope: !326, file: !13, line: 110, type: !257)
!328 = !DILocation(line: 110, column: 28, scope: !326)
!329 = !DILocalVariable(name: "node", arg: 2, scope: !326, file: !13, line: 110, type: !11)
!330 = !DILocation(line: 110, column: 43, scope: !326)
!331 = !DILocalVariable(name: "next", scope: !326, file: !13, line: 112, type: !11)
!332 = !DILocation(line: 112, column: 17, scope: !326)
!333 = !DILocation(line: 114, column: 30, scope: !334)
!334 = distinct !DILexicalBlock(scope: !326, file: !13, line: 114, column: 9)
!335 = !DILocation(line: 114, column: 36, scope: !334)
!336 = !DILocation(line: 114, column: 9, scope: !334)
!337 = !DILocation(line: 114, column: 42, scope: !334)
!338 = !DILocation(line: 114, column: 9, scope: !326)
!339 = !DILocation(line: 115, column: 54, scope: !340)
!340 = distinct !DILexicalBlock(scope: !334, file: !13, line: 114, column: 51)
!341 = !DILocation(line: 115, column: 57, scope: !340)
!342 = !DILocation(line: 115, column: 63, scope: !340)
!343 = !DILocation(line: 115, column: 30, scope: !340)
!344 = !DILocation(line: 115, column: 14, scope: !340)
!345 = !DILocation(line: 116, column: 13, scope: !346)
!346 = distinct !DILexicalBlock(scope: !340, file: !13, line: 116, column: 13)
!347 = !DILocation(line: 116, column: 21, scope: !346)
!348 = !DILocation(line: 116, column: 18, scope: !346)
!349 = !DILocation(line: 116, column: 13, scope: !340)
!350 = !DILocation(line: 117, column: 13, scope: !351)
!351 = distinct !DILexicalBlock(scope: !346, file: !13, line: 116, column: 27)
!352 = !DILocation(line: 119, column: 35, scope: !340)
!353 = !DILocation(line: 119, column: 41, scope: !340)
!354 = !DILocation(line: 119, column: 9, scope: !340)
!355 = !DILocation(line: 120, column: 5, scope: !340)
!356 = !DILocation(line: 121, column: 47, scope: !326)
!357 = !DILocation(line: 121, column: 53, scope: !326)
!358 = !DILocation(line: 121, column: 26, scope: !326)
!359 = !DILocation(line: 121, column: 10, scope: !326)
!360 = !DILocation(line: 122, column: 26, scope: !326)
!361 = !DILocation(line: 122, column: 32, scope: !326)
!362 = !DILocation(line: 122, column: 5, scope: !326)
!363 = !DILocation(line: 123, column: 1, scope: !326)
!364 = distinct !DISubprogram(name: "vatomicptr_write_rlx", scope: !365, file: !365, line: 576, type: !366, scopeLine: 577, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2, retainedNodes: !103)
!365 = !DIFile(filename: "libvsync/include/vsync/atomic/internal/builtins.h", directory: "/opt", checksumkind: CSK_MD5, checksum: "e869ed6c255b7830945962ef2e0d4533")
!366 = !DISubroutineType(types: !367)
!367 = !{null, !368, !5}
!368 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !17, size: 64)
!369 = !DILocalVariable(name: "a", arg: 1, scope: !364, file: !365, line: 576, type: !368)
!370 = !DILocation(line: 576, column: 36, scope: !364)
!371 = !DILocalVariable(name: "v", arg: 2, scope: !364, file: !365, line: 576, type: !5)
!372 = !DILocation(line: 576, column: 45, scope: !364)
!373 = !DILocation(line: 578, column: 5, scope: !364)
!374 = !{i64 2147944918}
!375 = !DILocation(line: 579, column: 23, scope: !364)
!376 = !DILocation(line: 579, column: 26, scope: !364)
!377 = !DILocation(line: 579, column: 30, scope: !364)
!378 = !DILocation(line: 579, column: 5, scope: !364)
!379 = !DILocation(line: 580, column: 5, scope: !364)
!380 = !{i64 2147944964}
!381 = !DILocation(line: 581, column: 1, scope: !364)
!382 = distinct !DISubprogram(name: "vatomic32_write_rlx", scope: !365, file: !365, line: 459, type: !383, scopeLine: 460, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2, retainedNodes: !103)
!383 = !DISubroutineType(types: !384)
!384 = !{null, !385, !27}
!385 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !23, size: 64)
!386 = !DILocalVariable(name: "a", arg: 1, scope: !382, file: !365, line: 459, type: !385)
!387 = !DILocation(line: 459, column: 34, scope: !382)
!388 = !DILocalVariable(name: "v", arg: 2, scope: !382, file: !365, line: 459, type: !27)
!389 = !DILocation(line: 459, column: 47, scope: !382)
!390 = !DILocation(line: 461, column: 5, scope: !382)
!391 = !{i64 2147944162}
!392 = !DILocation(line: 462, column: 23, scope: !382)
!393 = !DILocation(line: 462, column: 26, scope: !382)
!394 = !DILocation(line: 462, column: 30, scope: !382)
!395 = !DILocation(line: 462, column: 5, scope: !382)
!396 = !DILocation(line: 463, column: 5, scope: !382)
!397 = !{i64 2147944208}
!398 = !DILocation(line: 464, column: 1, scope: !382)
!399 = distinct !DISubprogram(name: "vatomicptr_cmpxchg", scope: !365, file: !365, line: 1297, type: !400, scopeLine: 1298, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2, retainedNodes: !103)
!400 = !DISubroutineType(types: !401)
!401 = !{!5, !368, !5, !5}
!402 = !DILocalVariable(name: "a", arg: 1, scope: !399, file: !365, line: 1297, type: !368)
!403 = !DILocation(line: 1297, column: 34, scope: !399)
!404 = !DILocalVariable(name: "e", arg: 2, scope: !399, file: !365, line: 1297, type: !5)
!405 = !DILocation(line: 1297, column: 43, scope: !399)
!406 = !DILocalVariable(name: "v", arg: 3, scope: !399, file: !365, line: 1297, type: !5)
!407 = !DILocation(line: 1297, column: 52, scope: !399)
!408 = !DILocalVariable(name: "exp", scope: !399, file: !365, line: 1299, type: !5)
!409 = !DILocation(line: 1299, column: 11, scope: !399)
!410 = !DILocation(line: 1299, column: 25, scope: !399)
!411 = !DILocation(line: 1300, column: 5, scope: !399)
!412 = !{i64 2147948858}
!413 = !DILocation(line: 1301, column: 34, scope: !399)
!414 = !DILocation(line: 1301, column: 37, scope: !399)
!415 = !DILocation(line: 1301, column: 55, scope: !399)
!416 = !DILocation(line: 1301, column: 5, scope: !399)
!417 = !DILocation(line: 1304, column: 5, scope: !399)
!418 = !{i64 2147948912}
!419 = !DILocation(line: 1305, column: 12, scope: !399)
!420 = !DILocation(line: 1305, column: 5, scope: !399)
!421 = distinct !DISubprogram(name: "vatomicptr_xchg", scope: !365, file: !365, line: 893, type: !422, scopeLine: 894, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2, retainedNodes: !103)
!422 = !DISubroutineType(types: !423)
!423 = !{!5, !368, !5}
!424 = !DILocalVariable(name: "a", arg: 1, scope: !421, file: !365, line: 893, type: !368)
!425 = !DILocation(line: 893, column: 31, scope: !421)
!426 = !DILocalVariable(name: "v", arg: 2, scope: !421, file: !365, line: 893, type: !5)
!427 = !DILocation(line: 893, column: 40, scope: !421)
!428 = !DILocation(line: 895, column: 5, scope: !421)
!429 = !{i64 2147946682}
!430 = !DILocalVariable(name: "tmp", scope: !421, file: !365, line: 896, type: !5)
!431 = !DILocation(line: 896, column: 11, scope: !421)
!432 = !DILocation(line: 897, column: 10, scope: !421)
!433 = !DILocation(line: 897, column: 13, scope: !421)
!434 = !DILocation(line: 897, column: 25, scope: !421)
!435 = !DILocation(line: 896, column: 25, scope: !421)
!436 = !DILocation(line: 898, column: 5, scope: !421)
!437 = !{i64 2147946728}
!438 = !DILocation(line: 899, column: 12, scope: !421)
!439 = !DILocation(line: 899, column: 5, scope: !421)
!440 = distinct !DISubprogram(name: "vatomicptr_write_rel", scope: !365, file: !365, line: 563, type: !366, scopeLine: 564, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2, retainedNodes: !103)
!441 = !DILocalVariable(name: "a", arg: 1, scope: !440, file: !365, line: 563, type: !368)
!442 = !DILocation(line: 563, column: 36, scope: !440)
!443 = !DILocalVariable(name: "v", arg: 2, scope: !440, file: !365, line: 563, type: !5)
!444 = !DILocation(line: 563, column: 45, scope: !440)
!445 = !DILocation(line: 565, column: 5, scope: !440)
!446 = !{i64 2147944834}
!447 = !DILocation(line: 566, column: 23, scope: !440)
!448 = !DILocation(line: 566, column: 26, scope: !440)
!449 = !DILocation(line: 566, column: 30, scope: !440)
!450 = !DILocation(line: 566, column: 5, scope: !440)
!451 = !DILocation(line: 567, column: 5, scope: !440)
!452 = !{i64 2147944880}
!453 = !DILocation(line: 568, column: 1, scope: !440)
!454 = distinct !DISubprogram(name: "vatomic32_await_eq_acq", scope: !455, file: !455, line: 4390, type: !456, scopeLine: 4391, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2, retainedNodes: !103)
!455 = !DIFile(filename: "libvsync/include/vsync/atomic/internal/fallback.h", directory: "/opt", checksumkind: CSK_MD5, checksum: "c23435a61c20c52067ad3a797590fbbd")
!456 = !DISubroutineType(types: !457)
!457 = !{!27, !385, !27}
!458 = !DILocalVariable(name: "a", arg: 1, scope: !454, file: !455, line: 4390, type: !385)
!459 = !DILocation(line: 4390, column: 37, scope: !454)
!460 = !DILocalVariable(name: "c", arg: 2, scope: !454, file: !455, line: 4390, type: !27)
!461 = !DILocation(line: 4390, column: 50, scope: !454)
!462 = !DILocalVariable(name: "ret", scope: !454, file: !455, line: 4392, type: !27)
!463 = !DILocation(line: 4392, column: 15, scope: !454)
!464 = !DILocation(line: 4392, column: 21, scope: !454)
!465 = !DILocalVariable(name: "o", scope: !454, file: !455, line: 4393, type: !27)
!466 = !DILocation(line: 4393, column: 15, scope: !454)
!467 = !DILocation(line: 4394, column: 5, scope: !468)
!468 = distinct !DILexicalBlock(scope: !454, file: !455, line: 4394, column: 5)
!469 = !DILocation(line: 4394, column: 5, scope: !470)
!470 = distinct !DILexicalBlock(scope: !468, file: !455, line: 4394, column: 5)
!471 = !DILocation(line: 4395, column: 9, scope: !472)
!472 = distinct !DILexicalBlock(scope: !470, file: !455, line: 4394, column: 52)
!473 = !DILocation(line: 4395, column: 9, scope: !474)
!474 = distinct !DILexicalBlock(scope: !472, file: !455, line: 4395, column: 9)
!475 = !DILocation(line: 4396, column: 15, scope: !472)
!476 = !DILocation(line: 4396, column: 13, scope: !472)
!477 = !DILocation(line: 4397, column: 5, scope: !472)
!478 = distinct !{!478, !467, !479, !130}
!479 = !DILocation(line: 4397, column: 5, scope: !468)
!480 = !DILocation(line: 4398, column: 12, scope: !454)
!481 = !DILocation(line: 4398, column: 5, scope: !454)
!482 = distinct !DISubprogram(name: "verification_loop_begin", scope: !154, file: !154, line: 28, type: !78, scopeLine: 29, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2)
!483 = !DILocation(line: 31, column: 1, scope: !482)
!484 = distinct !DISubprogram(name: "verification_spin_start", scope: !154, file: !154, line: 33, type: !78, scopeLine: 34, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2)
!485 = !DILocation(line: 36, column: 1, scope: !484)
!486 = distinct !DISubprogram(name: "vatomic32_read_acq", scope: !365, file: !365, line: 186, type: !487, scopeLine: 187, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2, retainedNodes: !103)
!487 = !DISubroutineType(types: !488)
!488 = !{!27, !385}
!489 = !DILocalVariable(name: "a", arg: 1, scope: !486, file: !365, line: 186, type: !385)
!490 = !DILocation(line: 186, column: 33, scope: !486)
!491 = !DILocation(line: 188, column: 5, scope: !486)
!492 = !{i64 2147942566}
!493 = !DILocalVariable(name: "tmp", scope: !486, file: !365, line: 189, type: !27)
!494 = !DILocation(line: 189, column: 15, scope: !486)
!495 = !DILocation(line: 190, column: 10, scope: !486)
!496 = !DILocation(line: 190, column: 13, scope: !486)
!497 = !DILocation(line: 189, column: 32, scope: !486)
!498 = !DILocation(line: 191, column: 5, scope: !486)
!499 = !{i64 2147942612}
!500 = !DILocation(line: 192, column: 12, scope: !486)
!501 = !DILocation(line: 192, column: 5, scope: !486)
!502 = distinct !DISubprogram(name: "verification_spin_end", scope: !154, file: !154, line: 38, type: !503, scopeLine: 39, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2, retainedNodes: !103)
!503 = !DISubroutineType(types: !504)
!504 = !{null, !102}
!505 = !DILocalVariable(name: "v", arg: 1, scope: !502, file: !154, line: 38, type: !102)
!506 = !DILocation(line: 38, column: 27, scope: !502)
!507 = !DILocation(line: 41, column: 1, scope: !502)
!508 = distinct !DISubprogram(name: "vatomicptr_read_rlx", scope: !365, file: !365, line: 336, type: !509, scopeLine: 337, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2, retainedNodes: !103)
!509 = !DISubroutineType(types: !510)
!510 = !{!5, !368}
!511 = !DILocalVariable(name: "a", arg: 1, scope: !508, file: !365, line: 336, type: !368)
!512 = !DILocation(line: 336, column: 35, scope: !508)
!513 = !DILocation(line: 338, column: 5, scope: !508)
!514 = !{i64 2147943406}
!515 = !DILocalVariable(name: "tmp", scope: !508, file: !365, line: 339, type: !5)
!516 = !DILocation(line: 339, column: 11, scope: !508)
!517 = !DILocation(line: 340, column: 10, scope: !508)
!518 = !DILocation(line: 340, column: 13, scope: !508)
!519 = !DILocation(line: 339, column: 25, scope: !508)
!520 = !DILocation(line: 341, column: 5, scope: !508)
!521 = !{i64 2147943452}
!522 = !DILocation(line: 342, column: 12, scope: !508)
!523 = !DILocation(line: 342, column: 5, scope: !508)
!524 = distinct !DISubprogram(name: "vatomicptr_cmpxchg_rel", scope: !365, file: !365, line: 1331, type: !400, scopeLine: 1332, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2, retainedNodes: !103)
!525 = !DILocalVariable(name: "a", arg: 1, scope: !524, file: !365, line: 1331, type: !368)
!526 = !DILocation(line: 1331, column: 38, scope: !524)
!527 = !DILocalVariable(name: "e", arg: 2, scope: !524, file: !365, line: 1331, type: !5)
!528 = !DILocation(line: 1331, column: 47, scope: !524)
!529 = !DILocalVariable(name: "v", arg: 3, scope: !524, file: !365, line: 1331, type: !5)
!530 = !DILocation(line: 1331, column: 56, scope: !524)
!531 = !DILocalVariable(name: "exp", scope: !524, file: !365, line: 1333, type: !5)
!532 = !DILocation(line: 1333, column: 11, scope: !524)
!533 = !DILocation(line: 1333, column: 25, scope: !524)
!534 = !DILocation(line: 1334, column: 5, scope: !524)
!535 = !{i64 2147949042}
!536 = !DILocation(line: 1335, column: 34, scope: !524)
!537 = !DILocation(line: 1335, column: 37, scope: !524)
!538 = !DILocation(line: 1335, column: 55, scope: !524)
!539 = !DILocation(line: 1335, column: 5, scope: !524)
!540 = !DILocation(line: 1338, column: 5, scope: !524)
!541 = !{i64 2147949096}
!542 = !DILocation(line: 1339, column: 12, scope: !524)
!543 = !DILocation(line: 1339, column: 5, scope: !524)
!544 = distinct !DISubprogram(name: "vatomicptr_await_neq_rlx", scope: !455, file: !455, line: 4358, type: !422, scopeLine: 4359, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2, retainedNodes: !103)
!545 = !DILocalVariable(name: "a", arg: 1, scope: !544, file: !455, line: 4358, type: !368)
!546 = !DILocation(line: 4358, column: 40, scope: !544)
!547 = !DILocalVariable(name: "c", arg: 2, scope: !544, file: !455, line: 4358, type: !5)
!548 = !DILocation(line: 4358, column: 49, scope: !544)
!549 = !DILocalVariable(name: "cur", scope: !544, file: !455, line: 4360, type: !5)
!550 = !DILocation(line: 4360, column: 11, scope: !544)
!551 = !DILocation(line: 4361, column: 5, scope: !552)
!552 = distinct !DILexicalBlock(scope: !544, file: !455, line: 4361, column: 5)
!553 = !DILocation(line: 4361, column: 5, scope: !554)
!554 = distinct !DILexicalBlock(scope: !552, file: !455, line: 4361, column: 5)
!555 = !DILocation(line: 4362, column: 9, scope: !556)
!556 = distinct !DILexicalBlock(scope: !554, file: !455, line: 4361, column: 60)
!557 = !DILocation(line: 4362, column: 9, scope: !558)
!558 = distinct !DILexicalBlock(scope: !556, file: !455, line: 4362, column: 9)
!559 = !DILocation(line: 4363, column: 5, scope: !556)
!560 = distinct !{!560, !551, !561, !130}
!561 = !DILocation(line: 4363, column: 5, scope: !552)
!562 = !DILocation(line: 4364, column: 12, scope: !544)
!563 = !DILocation(line: 4364, column: 5, scope: !544)
!564 = distinct !DISubprogram(name: "vatomicptr_read_acq", scope: !365, file: !365, line: 321, type: !509, scopeLine: 322, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2, retainedNodes: !103)
!565 = !DILocalVariable(name: "a", arg: 1, scope: !564, file: !365, line: 321, type: !368)
!566 = !DILocation(line: 321, column: 35, scope: !564)
!567 = !DILocation(line: 323, column: 5, scope: !564)
!568 = !{i64 2147943322}
!569 = !DILocalVariable(name: "tmp", scope: !564, file: !365, line: 324, type: !5)
!570 = !DILocation(line: 324, column: 11, scope: !564)
!571 = !DILocation(line: 325, column: 10, scope: !564)
!572 = !DILocation(line: 325, column: 13, scope: !564)
!573 = !DILocation(line: 324, column: 25, scope: !564)
!574 = !DILocation(line: 326, column: 5, scope: !564)
!575 = !{i64 2147943368}
!576 = !DILocation(line: 327, column: 12, scope: !564)
!577 = !DILocation(line: 327, column: 5, scope: !564)
!578 = distinct !DISubprogram(name: "vatomic32_write_rel", scope: !365, file: !365, line: 446, type: !383, scopeLine: 447, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2, retainedNodes: !103)
!579 = !DILocalVariable(name: "a", arg: 1, scope: !578, file: !365, line: 446, type: !385)
!580 = !DILocation(line: 446, column: 34, scope: !578)
!581 = !DILocalVariable(name: "v", arg: 2, scope: !578, file: !365, line: 446, type: !27)
!582 = !DILocation(line: 446, column: 47, scope: !578)
!583 = !DILocation(line: 448, column: 5, scope: !578)
!584 = !{i64 2147944078}
!585 = !DILocation(line: 449, column: 23, scope: !578)
!586 = !DILocation(line: 449, column: 26, scope: !578)
!587 = !DILocation(line: 449, column: 30, scope: !578)
!588 = !DILocation(line: 449, column: 5, scope: !578)
!589 = !DILocation(line: 450, column: 5, scope: !578)
!590 = !{i64 2147944124}
!591 = !DILocation(line: 451, column: 1, scope: !578)
