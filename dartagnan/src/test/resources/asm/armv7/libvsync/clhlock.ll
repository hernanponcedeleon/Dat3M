; ModuleID = '/opt/libvsync/test/spinlock/clhlock.c'
source_filename = "/opt/libvsync/test/spinlock/clhlock.c"
target datalayout = "e-m:e-p:32:32-Fi8-i64:64-v128:64:128-a:0:32-n32-S64"
target triple = "armv7-unknown-linux-gnueabihf"

%struct.clhlock_s = type { %struct.vatomicptr_s, %struct.clh_qnode_s }
%struct.vatomicptr_s = type { ptr }
%struct.clh_qnode_s = type { %struct.vatomic32_s }
%struct.vatomic32_s = type { i32 }
%struct.clh_node_s = type { ptr, ptr, %struct.clh_qnode_s }

@g_cs_x = internal global i32 0, align 4, !dbg !0
@g_cs_y = internal global i32 0, align 4, !dbg !74
@.str = private unnamed_addr constant [17 x i8] c"g_cs_x == g_cs_y\00", align 1, !dbg !28
@.str.1 = private unnamed_addr constant [46 x i8] c"/opt/libvsync/include/test/boilerplate/lock.h\00", align 1, !dbg !35
@__PRETTY_FUNCTION__.check = private unnamed_addr constant [17 x i8] c"void check(void)\00", align 1, !dbg !40
@.str.2 = private unnamed_addr constant [22 x i8] c"g_cs_x == (3 + 1 + 0)\00", align 1, !dbg !44
@lock = dso_local global %struct.clhlock_s zeroinitializer, align 4, !dbg !49
@node = dso_local global [3 x %struct.clh_node_s] zeroinitializer, align 4, !dbg !63
@initial = dso_local global %struct.clh_qnode_s zeroinitializer, align 4, !dbg !61

; Function Attrs: noinline nounwind optnone
define dso_local void @post() #0 !dbg !84 {
  ret void, !dbg !87
}

; Function Attrs: noinline nounwind optnone
define dso_local void @fini() #0 !dbg !88 {
  ret void, !dbg !89
}

; Function Attrs: noinline nounwind optnone
define dso_local void @cs() #0 !dbg !90 {
  %1 = load i32, ptr @g_cs_x, align 4, !dbg !91
  %2 = add i32 %1, 1, !dbg !91
  store i32 %2, ptr @g_cs_x, align 4, !dbg !91
  %3 = load i32, ptr @g_cs_y, align 4, !dbg !92
  %4 = add i32 %3, 1, !dbg !92
  store i32 %4, ptr @g_cs_y, align 4, !dbg !92
  ret void, !dbg !93
}

; Function Attrs: noinline nounwind optnone
define dso_local void @check() #0 !dbg !94 {
  %1 = load i32, ptr @g_cs_x, align 4, !dbg !95
  %2 = load i32, ptr @g_cs_y, align 4, !dbg !95
  %3 = icmp eq i32 %1, %2, !dbg !95
  br i1 %3, label %4, label %5, !dbg !98

4:                                                ; preds = %0
  br label %6, !dbg !98

5:                                                ; preds = %0
  call void @__assert_fail(ptr noundef @.str, ptr noundef @.str.1, i32 noundef 100, ptr noundef @__PRETTY_FUNCTION__.check) #4, !dbg !95
  unreachable, !dbg !95

6:                                                ; preds = %4
  %7 = load i32, ptr @g_cs_x, align 4, !dbg !99
  %8 = icmp eq i32 %7, 4, !dbg !99
  br i1 %8, label %9, label %10, !dbg !102

9:                                                ; preds = %6
  br label %11, !dbg !102

10:                                               ; preds = %6
  call void @__assert_fail(ptr noundef @.str.2, ptr noundef @.str.1, i32 noundef 101, ptr noundef @__PRETTY_FUNCTION__.check) #4, !dbg !99
  unreachable, !dbg !99

11:                                               ; preds = %9
  ret void, !dbg !103
}

; Function Attrs: cold noreturn nounwind
declare void @__assert_fail(ptr noundef, ptr noundef, i32 noundef, ptr noundef) #1

; Function Attrs: noinline nounwind optnone
define dso_local i32 @main() #0 !dbg !104 {
  %1 = alloca i32, align 4
  %2 = alloca [3 x i32], align 4
  %3 = alloca i32, align 4
  %4 = alloca i32, align 4
  store i32 0, ptr %1, align 4
    #dbg_declare(ptr %2, !109, !DIExpression(), !114)
  call void @init(), !dbg !115
  call void @verification_loop_bound(i32 noundef 4), !dbg !116
    #dbg_declare(ptr %3, !117, !DIExpression(), !119)
  store i32 0, ptr %3, align 4, !dbg !119
  br label %5, !dbg !120

5:                                                ; preds = %14, %0
  %6 = load i32, ptr %3, align 4, !dbg !121
  %7 = icmp ult i32 %6, 3, !dbg !123
  br i1 %7, label %8, label %17, !dbg !124

8:                                                ; preds = %5
  %9 = load i32, ptr %3, align 4, !dbg !125
  %10 = getelementptr inbounds [3 x i32], ptr %2, i32 0, i32 %9, !dbg !127
  %11 = load i32, ptr %3, align 4, !dbg !128
  %12 = inttoptr i32 %11 to ptr, !dbg !129
  %13 = call i32 @pthread_create(ptr noundef %10, ptr noundef null, ptr noundef @run, ptr noundef %12) #5, !dbg !130
  br label %14, !dbg !131

14:                                               ; preds = %8
  %15 = load i32, ptr %3, align 4, !dbg !132
  %16 = add i32 %15, 1, !dbg !132
  store i32 %16, ptr %3, align 4, !dbg !132
  br label %5, !dbg !133, !llvm.loop !134

17:                                               ; preds = %5
  call void @post(), !dbg !137
  call void @verification_loop_bound(i32 noundef 4), !dbg !138
    #dbg_declare(ptr %4, !139, !DIExpression(), !141)
  store i32 0, ptr %4, align 4, !dbg !141
  br label %18, !dbg !142

18:                                               ; preds = %26, %17
  %19 = load i32, ptr %4, align 4, !dbg !143
  %20 = icmp ult i32 %19, 3, !dbg !145
  br i1 %20, label %21, label %29, !dbg !146

21:                                               ; preds = %18
  %22 = load i32, ptr %4, align 4, !dbg !147
  %23 = getelementptr inbounds [3 x i32], ptr %2, i32 0, i32 %22, !dbg !149
  %24 = load i32, ptr %23, align 4, !dbg !149
  %25 = call i32 @pthread_join(i32 noundef %24, ptr noundef null), !dbg !150
  br label %26, !dbg !151

26:                                               ; preds = %21
  %27 = load i32, ptr %4, align 4, !dbg !152
  %28 = add i32 %27, 1, !dbg !152
  store i32 %28, ptr %4, align 4, !dbg !152
  br label %18, !dbg !153, !llvm.loop !154

29:                                               ; preds = %18
  call void @check(), !dbg !156
  call void @fini(), !dbg !157
  ret i32 0, !dbg !158
}

; Function Attrs: noinline nounwind optnone
define dso_local void @init() #0 !dbg !159 {
  %1 = alloca i32, align 4
  call void @clhlock_init(ptr noundef @lock), !dbg !160
  call void @verification_loop_bound(i32 noundef 4), !dbg !161
    #dbg_declare(ptr %1, !162, !DIExpression(), !164)
  store i32 0, ptr %1, align 4, !dbg !164
  br label %2, !dbg !165

2:                                                ; preds = %8, %0
  %3 = load i32, ptr %1, align 4, !dbg !166
  %4 = icmp slt i32 %3, 3, !dbg !168
  br i1 %4, label %5, label %11, !dbg !169

5:                                                ; preds = %2
  %6 = load i32, ptr %1, align 4, !dbg !170
  %7 = getelementptr inbounds [3 x %struct.clh_node_s], ptr @node, i32 0, i32 %6, !dbg !172
  call void @clhlock_node_init(ptr noundef %7), !dbg !173
  br label %8, !dbg !174

8:                                                ; preds = %5
  %9 = load i32, ptr %1, align 4, !dbg !175
  %10 = add nsw i32 %9, 1, !dbg !175
  store i32 %10, ptr %1, align 4, !dbg !175
  br label %2, !dbg !176, !llvm.loop !177

11:                                               ; preds = %2
  ret void, !dbg !179
}

; Function Attrs: noinline nounwind optnone
define internal void @verification_loop_bound(i32 noundef %0) #0 !dbg !180 {
  %2 = alloca i32, align 4
  store i32 %0, ptr %2, align 4
    #dbg_declare(ptr %2, !184, !DIExpression(), !185)
  %3 = load i32, ptr %2, align 4, !dbg !186
  call void @__VERIFIER_loop_bound(i32 noundef %3), !dbg !187
  ret void, !dbg !188
}

; Function Attrs: nounwind
declare i32 @pthread_create(ptr noundef, ptr noundef, ptr noundef, ptr noundef) #2

; Function Attrs: noinline nounwind optnone
define internal ptr @run(ptr noundef %0) #0 !dbg !189 {
  %2 = alloca ptr, align 4
  %3 = alloca i32, align 4
  %4 = alloca i32, align 4
  %5 = alloca i32, align 4
  %6 = alloca i32, align 4
  store ptr %0, ptr %2, align 4
    #dbg_declare(ptr %2, !192, !DIExpression(), !193)
    #dbg_declare(ptr %3, !194, !DIExpression(), !195)
  %7 = load ptr, ptr %2, align 4, !dbg !196
  %8 = ptrtoint ptr %7 to i32, !dbg !197
  store i32 %8, ptr %3, align 4, !dbg !195
  call void @verification_loop_bound(i32 noundef 3), !dbg !198
    #dbg_declare(ptr %4, !199, !DIExpression(), !201)
  store i32 0, ptr %4, align 4, !dbg !201
  br label %9, !dbg !202

9:                                                ; preds = %64, %1
  %10 = load i32, ptr %4, align 4, !dbg !203
  %11 = icmp eq i32 %10, 0, !dbg !205
  br i1 %11, label %21, label %12, !dbg !206

12:                                               ; preds = %9
  %13 = load i32, ptr %4, align 4, !dbg !207
  %14 = icmp eq i32 %13, 1, !dbg !207
  br i1 %14, label %15, label %19, !dbg !207

15:                                               ; preds = %12
  %16 = load i32, ptr %3, align 4, !dbg !207
  %17 = add i32 %16, 1, !dbg !207
  %18 = icmp ult i32 %17, 2, !dbg !207
  br label %19

19:                                               ; preds = %15, %12
  %20 = phi i1 [ false, %12 ], [ %18, %15 ], !dbg !208
  br label %21, !dbg !206

21:                                               ; preds = %19, %9
  %22 = phi i1 [ true, %9 ], [ %20, %19 ]
  br i1 %22, label %23, label %67, !dbg !209

23:                                               ; preds = %21
  call void @verification_loop_bound(i32 noundef 2), !dbg !210
    #dbg_declare(ptr %5, !212, !DIExpression(), !214)
  store i32 0, ptr %5, align 4, !dbg !214
  br label %24, !dbg !215

24:                                               ; preds = %40, %23
  %25 = load i32, ptr %5, align 4, !dbg !216
  %26 = icmp eq i32 %25, 0, !dbg !218
  br i1 %26, label %36, label %27, !dbg !219

27:                                               ; preds = %24
  %28 = load i32, ptr %5, align 4, !dbg !220
  %29 = icmp eq i32 %28, 1, !dbg !220
  br i1 %29, label %30, label %34, !dbg !220

30:                                               ; preds = %27
  %31 = load i32, ptr %3, align 4, !dbg !220
  %32 = add i32 %31, 1, !dbg !220
  %33 = icmp ult i32 %32, 1, !dbg !220
  br label %34

34:                                               ; preds = %30, %27
  %35 = phi i1 [ false, %27 ], [ %33, %30 ], !dbg !221
  br label %36, !dbg !219

36:                                               ; preds = %34, %24
  %37 = phi i1 [ true, %24 ], [ %35, %34 ]
  br i1 %37, label %38, label %43, !dbg !222

38:                                               ; preds = %36
  %39 = load i32, ptr %3, align 4, !dbg !223
  call void @acquire(i32 noundef %39), !dbg !225
  call void @cs(), !dbg !226
  br label %40, !dbg !227

40:                                               ; preds = %38
  %41 = load i32, ptr %5, align 4, !dbg !228
  %42 = add nsw i32 %41, 1, !dbg !228
  store i32 %42, ptr %5, align 4, !dbg !228
  br label %24, !dbg !229, !llvm.loop !230

43:                                               ; preds = %36
  call void @verification_loop_bound(i32 noundef 2), !dbg !232
    #dbg_declare(ptr %6, !233, !DIExpression(), !235)
  store i32 0, ptr %6, align 4, !dbg !235
  br label %44, !dbg !236

44:                                               ; preds = %60, %43
  %45 = load i32, ptr %6, align 4, !dbg !237
  %46 = icmp eq i32 %45, 0, !dbg !239
  br i1 %46, label %56, label %47, !dbg !240

47:                                               ; preds = %44
  %48 = load i32, ptr %6, align 4, !dbg !241
  %49 = icmp eq i32 %48, 1, !dbg !241
  br i1 %49, label %50, label %54, !dbg !241

50:                                               ; preds = %47
  %51 = load i32, ptr %3, align 4, !dbg !241
  %52 = add i32 %51, 1, !dbg !241
  %53 = icmp ult i32 %52, 1, !dbg !241
  br label %54

54:                                               ; preds = %50, %47
  %55 = phi i1 [ false, %47 ], [ %53, %50 ], !dbg !242
  br label %56, !dbg !240

56:                                               ; preds = %54, %44
  %57 = phi i1 [ true, %44 ], [ %55, %54 ]
  br i1 %57, label %58, label %63, !dbg !243

58:                                               ; preds = %56
  %59 = load i32, ptr %3, align 4, !dbg !244
  call void @release(i32 noundef %59), !dbg !246
  br label %60, !dbg !247

60:                                               ; preds = %58
  %61 = load i32, ptr %6, align 4, !dbg !248
  %62 = add nsw i32 %61, 1, !dbg !248
  store i32 %62, ptr %6, align 4, !dbg !248
  br label %44, !dbg !249, !llvm.loop !250

63:                                               ; preds = %56
  br label %64, !dbg !252

64:                                               ; preds = %63
  %65 = load i32, ptr %4, align 4, !dbg !253
  %66 = add nsw i32 %65, 1, !dbg !253
  store i32 %66, ptr %4, align 4, !dbg !253
  br label %9, !dbg !254, !llvm.loop !255

67:                                               ; preds = %21
  ret ptr null, !dbg !257
}

declare i32 @pthread_join(i32 noundef, ptr noundef) #3

; Function Attrs: noinline nounwind optnone
define internal void @clhlock_init(ptr noundef %0) #0 !dbg !258 {
  %2 = alloca ptr, align 4
  store ptr %0, ptr %2, align 4
    #dbg_declare(ptr %2, !262, !DIExpression(), !263)
  %3 = load ptr, ptr %2, align 4, !dbg !264
  %4 = getelementptr inbounds %struct.clhlock_s, ptr %3, i32 0, i32 1, !dbg !265
  %5 = getelementptr inbounds %struct.clh_qnode_s, ptr %4, i32 0, i32 0, !dbg !266
  call void @vatomic32_init(ptr noundef %5, i32 noundef 0), !dbg !267
  %6 = load ptr, ptr %2, align 4, !dbg !268
  %7 = getelementptr inbounds %struct.clhlock_s, ptr %6, i32 0, i32 0, !dbg !269
  %8 = load ptr, ptr %2, align 4, !dbg !270
  %9 = getelementptr inbounds %struct.clhlock_s, ptr %8, i32 0, i32 1, !dbg !271
  call void @vatomicptr_init(ptr noundef %7, ptr noundef %9), !dbg !272
  ret void, !dbg !273
}

; Function Attrs: noinline nounwind optnone
define internal void @clhlock_node_init(ptr noundef %0) #0 !dbg !274 {
  %2 = alloca ptr, align 4
  store ptr %0, ptr %2, align 4
    #dbg_declare(ptr %2, !278, !DIExpression(), !279)
  %3 = load ptr, ptr %2, align 4, !dbg !280
  %4 = getelementptr inbounds %struct.clh_node_s, ptr %3, i32 0, i32 2, !dbg !281
  %5 = getelementptr inbounds %struct.clh_qnode_s, ptr %4, i32 0, i32 0, !dbg !282
  call void @vatomic32_init(ptr noundef %5, i32 noundef 0), !dbg !283
  %6 = load ptr, ptr %2, align 4, !dbg !284
  %7 = getelementptr inbounds %struct.clh_node_s, ptr %6, i32 0, i32 2, !dbg !285
  %8 = load ptr, ptr %2, align 4, !dbg !286
  %9 = getelementptr inbounds %struct.clh_node_s, ptr %8, i32 0, i32 1, !dbg !287
  store ptr %7, ptr %9, align 4, !dbg !288
  %10 = load ptr, ptr %2, align 4, !dbg !289
  %11 = getelementptr inbounds %struct.clh_node_s, ptr %10, i32 0, i32 0, !dbg !290
  store ptr null, ptr %11, align 4, !dbg !291
  ret void, !dbg !292
}

; Function Attrs: noinline nounwind optnone
define dso_local void @acquire(i32 noundef %0) #0 !dbg !293 {
  %2 = alloca i32, align 4
  store i32 %0, ptr %2, align 4
    #dbg_declare(ptr %2, !294, !DIExpression(), !295)
  %3 = load i32, ptr %2, align 4, !dbg !296
  %4 = getelementptr inbounds [3 x %struct.clh_node_s], ptr @node, i32 0, i32 %3, !dbg !297
  call void @clhlock_acquire(ptr noundef @lock, ptr noundef %4), !dbg !298
  ret void, !dbg !299
}

; Function Attrs: noinline nounwind optnone
define internal void @clhlock_acquire(ptr noundef %0, ptr noundef %1) #0 !dbg !300 {
  %3 = alloca ptr, align 4
  %4 = alloca ptr, align 4
  store ptr %0, ptr %3, align 4
    #dbg_declare(ptr %3, !303, !DIExpression(), !304)
  store ptr %1, ptr %4, align 4
    #dbg_declare(ptr %4, !305, !DIExpression(), !306)
  %5 = load ptr, ptr %4, align 4, !dbg !307
  %6 = getelementptr inbounds %struct.clh_node_s, ptr %5, i32 0, i32 1, !dbg !308
  %7 = load ptr, ptr %6, align 4, !dbg !308
  %8 = getelementptr inbounds %struct.clh_qnode_s, ptr %7, i32 0, i32 0, !dbg !309
  call void @vatomic32_write_rlx(ptr noundef %8, i32 noundef 1), !dbg !310
  %9 = load ptr, ptr %3, align 4, !dbg !311
  %10 = getelementptr inbounds %struct.clhlock_s, ptr %9, i32 0, i32 0, !dbg !312
  %11 = load ptr, ptr %4, align 4, !dbg !313
  %12 = getelementptr inbounds %struct.clh_node_s, ptr %11, i32 0, i32 1, !dbg !314
  %13 = load ptr, ptr %12, align 4, !dbg !314
  %14 = call ptr @vatomicptr_xchg(ptr noundef %10, ptr noundef %13), !dbg !315
  %15 = load ptr, ptr %4, align 4, !dbg !316
  %16 = getelementptr inbounds %struct.clh_node_s, ptr %15, i32 0, i32 0, !dbg !317
  store ptr %14, ptr %16, align 4, !dbg !318
  %17 = load ptr, ptr %4, align 4, !dbg !319
  %18 = getelementptr inbounds %struct.clh_node_s, ptr %17, i32 0, i32 0, !dbg !320
  %19 = load ptr, ptr %18, align 4, !dbg !320
  %20 = getelementptr inbounds %struct.clh_qnode_s, ptr %19, i32 0, i32 0, !dbg !321
  %21 = call i32 @vatomic32_await_eq_acq(ptr noundef %20, i32 noundef 0), !dbg !322
  ret void, !dbg !323
}

; Function Attrs: noinline nounwind optnone
define dso_local void @release(i32 noundef %0) #0 !dbg !324 {
  %2 = alloca i32, align 4
  store i32 %0, ptr %2, align 4
    #dbg_declare(ptr %2, !325, !DIExpression(), !326)
  %3 = load i32, ptr %2, align 4, !dbg !327
  %4 = getelementptr inbounds [3 x %struct.clh_node_s], ptr @node, i32 0, i32 %3, !dbg !328
  call void @clhlock_release(ptr noundef @lock, ptr noundef %4), !dbg !329
  ret void, !dbg !330
}

; Function Attrs: noinline nounwind optnone
define internal void @clhlock_release(ptr noundef %0, ptr noundef %1) #0 !dbg !331 {
  %3 = alloca ptr, align 4
  %4 = alloca ptr, align 4
  store ptr %0, ptr %3, align 4
    #dbg_declare(ptr %3, !332, !DIExpression(), !333)
  store ptr %1, ptr %4, align 4
    #dbg_declare(ptr %4, !334, !DIExpression(), !335)
  %5 = load ptr, ptr %4, align 4, !dbg !336
  %6 = getelementptr inbounds %struct.clh_node_s, ptr %5, i32 0, i32 1, !dbg !337
  %7 = load ptr, ptr %6, align 4, !dbg !337
  %8 = getelementptr inbounds %struct.clh_qnode_s, ptr %7, i32 0, i32 0, !dbg !338
  call void @vatomic32_write_rel(ptr noundef %8, i32 noundef 0), !dbg !339
  %9 = load ptr, ptr %4, align 4, !dbg !340
  %10 = getelementptr inbounds %struct.clh_node_s, ptr %9, i32 0, i32 0, !dbg !341
  %11 = load ptr, ptr %10, align 4, !dbg !341
  %12 = load ptr, ptr %4, align 4, !dbg !342
  %13 = getelementptr inbounds %struct.clh_node_s, ptr %12, i32 0, i32 1, !dbg !343
  store ptr %11, ptr %13, align 4, !dbg !344
  br label %14, !dbg !345

14:                                               ; preds = %2
  br label %15, !dbg !346

15:                                               ; preds = %14
  %16 = load ptr, ptr %3, align 4, !dbg !348
  br label %17, !dbg !348

17:                                               ; preds = %15
  br label %18, !dbg !350

18:                                               ; preds = %17
  br label %19, !dbg !348

19:                                               ; preds = %18
  br label %20, !dbg !346

20:                                               ; preds = %19
  ret void, !dbg !352
}

declare void @__VERIFIER_loop_bound(i32 noundef) #3

; Function Attrs: noinline nounwind optnone
define internal void @vatomic32_init(ptr noundef %0, i32 noundef %1) #0 !dbg !353 {
  %3 = alloca ptr, align 4
  %4 = alloca i32, align 4
  store ptr %0, ptr %3, align 4
    #dbg_declare(ptr %3, !358, !DIExpression(), !359)
  store i32 %1, ptr %4, align 4
    #dbg_declare(ptr %4, !360, !DIExpression(), !361)
  %5 = load ptr, ptr %3, align 4, !dbg !362
  %6 = load i32, ptr %4, align 4, !dbg !363
  call void @vatomic32_write(ptr noundef %5, i32 noundef %6), !dbg !364
  ret void, !dbg !365
}

; Function Attrs: noinline nounwind optnone
define internal void @vatomicptr_init(ptr noundef %0, ptr noundef %1) #0 !dbg !366 {
  %3 = alloca ptr, align 4
  %4 = alloca ptr, align 4
  store ptr %0, ptr %3, align 4
    #dbg_declare(ptr %3, !370, !DIExpression(), !371)
  store ptr %1, ptr %4, align 4
    #dbg_declare(ptr %4, !372, !DIExpression(), !373)
  %5 = load ptr, ptr %3, align 4, !dbg !374
  %6 = load ptr, ptr %4, align 4, !dbg !375
  call void @vatomicptr_write(ptr noundef %5, ptr noundef %6), !dbg !376
  ret void, !dbg !377
}

; Function Attrs: noinline nounwind optnone
define internal void @vatomic32_write(ptr noundef %0, i32 noundef %1) #0 !dbg !378 {
  %3 = alloca ptr, align 4
  %4 = alloca i32, align 4
  %5 = alloca i32, align 4
  store ptr %0, ptr %3, align 4
    #dbg_declare(ptr %3, !380, !DIExpression(), !381)
  store i32 %1, ptr %4, align 4
    #dbg_declare(ptr %4, !382, !DIExpression(), !383)
  call void asm sideeffect "", "~{memory}"() #5, !dbg !384, !srcloc !385
  %6 = load ptr, ptr %3, align 4, !dbg !386
  %7 = getelementptr inbounds %struct.vatomic32_s, ptr %6, i32 0, i32 0, !dbg !387
  %8 = load i32, ptr %4, align 4, !dbg !388
  store i32 %8, ptr %5, align 4, !dbg !389
  %9 = load i32, ptr %5, align 4, !dbg !389
  store atomic i32 %9, ptr %7 seq_cst, align 4, !dbg !389
  call void asm sideeffect "", "~{memory}"() #5, !dbg !390, !srcloc !391
  ret void, !dbg !392
}

; Function Attrs: noinline nounwind optnone
define internal void @vatomicptr_write(ptr noundef %0, ptr noundef %1) #0 !dbg !393 {
  %3 = alloca ptr, align 4
  %4 = alloca ptr, align 4
  %5 = alloca ptr, align 4
  store ptr %0, ptr %3, align 4
    #dbg_declare(ptr %3, !394, !DIExpression(), !395)
  store ptr %1, ptr %4, align 4
    #dbg_declare(ptr %4, !396, !DIExpression(), !397)
  call void asm sideeffect "", "~{memory}"() #5, !dbg !398, !srcloc !399
  %6 = load ptr, ptr %3, align 4, !dbg !400
  %7 = getelementptr inbounds %struct.vatomicptr_s, ptr %6, i32 0, i32 0, !dbg !401
  %8 = load ptr, ptr %4, align 4, !dbg !402
  store ptr %8, ptr %5, align 4, !dbg !403
  %9 = load i32, ptr %5, align 4, !dbg !403
  store atomic i32 %9, ptr %7 seq_cst, align 4, !dbg !403
  call void asm sideeffect "", "~{memory}"() #5, !dbg !404, !srcloc !405
  ret void, !dbg !406
}

; Function Attrs: noinline nounwind optnone
define internal void @vatomic32_write_rlx(ptr noundef %0, i32 noundef %1) #0 !dbg !407 {
  %3 = alloca ptr, align 4
  %4 = alloca i32, align 4
  %5 = alloca i32, align 4
  store ptr %0, ptr %3, align 4
    #dbg_declare(ptr %3, !408, !DIExpression(), !409)
  store i32 %1, ptr %4, align 4
    #dbg_declare(ptr %4, !410, !DIExpression(), !411)
  call void asm sideeffect "", "~{memory}"() #5, !dbg !412, !srcloc !413
  %6 = load ptr, ptr %3, align 4, !dbg !414
  %7 = getelementptr inbounds %struct.vatomic32_s, ptr %6, i32 0, i32 0, !dbg !415
  %8 = load i32, ptr %4, align 4, !dbg !416
  store i32 %8, ptr %5, align 4, !dbg !417
  %9 = load i32, ptr %5, align 4, !dbg !417
  store atomic i32 %9, ptr %7 monotonic, align 4, !dbg !417
  call void asm sideeffect "", "~{memory}"() #5, !dbg !418, !srcloc !419
  ret void, !dbg !420
}

; Function Attrs: noinline nounwind optnone
define internal ptr @vatomicptr_xchg(ptr noundef %0, ptr noundef %1) #0 !dbg !421 {
  %3 = alloca ptr, align 4
  %4 = alloca ptr, align 4
  %5 = alloca ptr, align 4
  %6 = alloca ptr, align 4
  %7 = alloca ptr, align 4
  store ptr %0, ptr %3, align 4
    #dbg_declare(ptr %3, !424, !DIExpression(), !425)
  store ptr %1, ptr %4, align 4
    #dbg_declare(ptr %4, !426, !DIExpression(), !427)
  call void asm sideeffect "", "~{memory}"() #5, !dbg !428, !srcloc !429
    #dbg_declare(ptr %5, !430, !DIExpression(), !431)
  %8 = load ptr, ptr %3, align 4, !dbg !432
  %9 = getelementptr inbounds %struct.vatomicptr_s, ptr %8, i32 0, i32 0, !dbg !433
  %10 = load ptr, ptr %4, align 4, !dbg !434
  store ptr %10, ptr %6, align 4, !dbg !435
  %11 = load i32, ptr %6, align 4, !dbg !435
  %12 = atomicrmw xchg ptr %9, i32 %11 seq_cst, align 4, !dbg !435
  store i32 %12, ptr %7, align 4, !dbg !435
  %13 = load ptr, ptr %7, align 4, !dbg !435
  store ptr %13, ptr %5, align 4, !dbg !431
  call void asm sideeffect "", "~{memory}"() #5, !dbg !436, !srcloc !437
  %14 = load ptr, ptr %5, align 4, !dbg !438
  ret ptr %14, !dbg !439
}

; Function Attrs: noinline nounwind optnone
define internal i32 @vatomic32_await_eq_acq(ptr noundef %0, i32 noundef %1) #0 !dbg !440 {
  %3 = alloca ptr, align 4
  %4 = alloca i32, align 4
  %5 = alloca i32, align 4
  %6 = alloca i32, align 4
  store ptr %0, ptr %3, align 4
    #dbg_declare(ptr %3, !443, !DIExpression(), !444)
  store i32 %1, ptr %4, align 4
    #dbg_declare(ptr %4, !445, !DIExpression(), !446)
    #dbg_declare(ptr %5, !447, !DIExpression(), !448)
  %7 = load i32, ptr %4, align 4, !dbg !449
  store i32 %7, ptr %5, align 4, !dbg !448
    #dbg_declare(ptr %6, !450, !DIExpression(), !451)
  store i32 0, ptr %6, align 4, !dbg !451
  call void @verification_loop_begin(), !dbg !452
  br label %8, !dbg !452

8:                                                ; preds = %22, %2
  call void @verification_spin_start(), !dbg !454
  %9 = load ptr, ptr %3, align 4, !dbg !454
  %10 = call i32 @vatomic32_read_acq(ptr noundef %9), !dbg !454
  store i32 %10, ptr %6, align 4, !dbg !454
  %11 = load i32, ptr %4, align 4, !dbg !454
  %12 = icmp ne i32 %10, %11, !dbg !454
  br i1 %12, label %13, label %14, !dbg !454

13:                                               ; preds = %8
  br label %15, !dbg !454

14:                                               ; preds = %8
  call void @verification_spin_end(i32 noundef 1), !dbg !454
  br label %15, !dbg !454

15:                                               ; preds = %14, %13
  %16 = phi i32 [ 1, %13 ], [ 0, %14 ], !dbg !454
  %17 = icmp ne i32 %16, 0, !dbg !452
  br i1 %17, label %18, label %23, !dbg !452

18:                                               ; preds = %15
  br label %19, !dbg !456

19:                                               ; preds = %18
  br label %20, !dbg !458

20:                                               ; preds = %19
  %21 = load i32, ptr %6, align 4, !dbg !460
  store i32 %21, ptr %5, align 4, !dbg !461
  br label %22, !dbg !462

22:                                               ; preds = %20
  call void @verification_spin_end(i32 noundef 0), !dbg !454
  br label %8, !dbg !454, !llvm.loop !463

23:                                               ; preds = %15
  %24 = load i32, ptr %5, align 4, !dbg !465
  ret i32 %24, !dbg !466
}

; Function Attrs: noinline nounwind optnone
define internal void @verification_loop_begin() #0 !dbg !467 {
  ret void, !dbg !468
}

; Function Attrs: noinline nounwind optnone
define internal void @verification_spin_start() #0 !dbg !469 {
  ret void, !dbg !470
}

; Function Attrs: noinline nounwind optnone
define internal i32 @vatomic32_read_acq(ptr noundef %0) #0 !dbg !471 {
  %2 = alloca ptr, align 4
  %3 = alloca i32, align 4
  %4 = alloca i32, align 4
  store ptr %0, ptr %2, align 4
    #dbg_declare(ptr %2, !474, !DIExpression(), !475)
  call void asm sideeffect "", "~{memory}"() #5, !dbg !476, !srcloc !477
    #dbg_declare(ptr %3, !478, !DIExpression(), !479)
  %5 = load ptr, ptr %2, align 4, !dbg !480
  %6 = getelementptr inbounds %struct.vatomic32_s, ptr %5, i32 0, i32 0, !dbg !481
  %7 = load atomic i32, ptr %6 acquire, align 4, !dbg !482
  store i32 %7, ptr %4, align 4, !dbg !482
  %8 = load i32, ptr %4, align 4, !dbg !482
  store i32 %8, ptr %3, align 4, !dbg !479
  call void asm sideeffect "", "~{memory}"() #5, !dbg !483, !srcloc !484
  %9 = load i32, ptr %3, align 4, !dbg !485
  ret i32 %9, !dbg !486
}

; Function Attrs: noinline nounwind optnone
define internal void @verification_spin_end(i32 noundef %0) #0 !dbg !487 {
  %2 = alloca i32, align 4
  store i32 %0, ptr %2, align 4
    #dbg_declare(ptr %2, !490, !DIExpression(), !491)
  ret void, !dbg !492
}

; Function Attrs: noinline nounwind optnone
define internal void @vatomic32_write_rel(ptr noundef %0, i32 noundef %1) #0 !dbg !493 {
  %3 = alloca ptr, align 4
  %4 = alloca i32, align 4
  %5 = alloca i32, align 4
  store ptr %0, ptr %3, align 4
    #dbg_declare(ptr %3, !494, !DIExpression(), !495)
  store i32 %1, ptr %4, align 4
    #dbg_declare(ptr %4, !496, !DIExpression(), !497)
  call void asm sideeffect "", "~{memory}"() #5, !dbg !498, !srcloc !499
  %6 = load ptr, ptr %3, align 4, !dbg !500
  %7 = getelementptr inbounds %struct.vatomic32_s, ptr %6, i32 0, i32 0, !dbg !501
  %8 = load i32, ptr %4, align 4, !dbg !502
  store i32 %8, ptr %5, align 4, !dbg !503
  %9 = load i32, ptr %5, align 4, !dbg !503
  store atomic i32 %9, ptr %7 release, align 4, !dbg !503
  call void asm sideeffect "", "~{memory}"() #5, !dbg !504, !srcloc !505
  ret void, !dbg !506
}

attributes #0 = { noinline nounwind optnone "frame-pointer"="all" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="generic" "target-features"="+armv7-a,+dsp,+fp64,+vfp2,+vfp2sp,+vfp3d16,+vfp3d16sp,-aes,-d32,-fp-armv8,-fp-armv8d16,-fp-armv8d16sp,-fp-armv8sp,-fp16,-fp16fml,-fullfp16,-neon,-sha2,-thumb-mode,-vfp3,-vfp3sp,-vfp4,-vfp4d16,-vfp4d16sp,-vfp4sp" }
attributes #1 = { cold noreturn nounwind "frame-pointer"="all" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="generic" "target-features"="+armv7-a,+dsp,+fp64,+vfp2,+vfp2sp,+vfp3d16,+vfp3d16sp,-aes,-d32,-fp-armv8,-fp-armv8d16,-fp-armv8d16sp,-fp-armv8sp,-fp16,-fp16fml,-fullfp16,-neon,-sha2,-thumb-mode,-vfp3,-vfp3sp,-vfp4,-vfp4d16,-vfp4d16sp,-vfp4sp" }
attributes #2 = { nounwind "frame-pointer"="all" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="generic" "target-features"="+armv7-a,+dsp,+fp64,+vfp2,+vfp2sp,+vfp3d16,+vfp3d16sp,-aes,-d32,-fp-armv8,-fp-armv8d16,-fp-armv8d16sp,-fp-armv8sp,-fp16,-fp16fml,-fullfp16,-neon,-sha2,-thumb-mode,-vfp3,-vfp3sp,-vfp4,-vfp4d16,-vfp4d16sp,-vfp4sp" }
attributes #3 = { "frame-pointer"="all" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="generic" "target-features"="+armv7-a,+dsp,+fp64,+vfp2,+vfp2sp,+vfp3d16,+vfp3d16sp,-aes,-d32,-fp-armv8,-fp-armv8d16,-fp-armv8d16sp,-fp-armv8sp,-fp16,-fp16fml,-fullfp16,-neon,-sha2,-thumb-mode,-vfp3,-vfp3sp,-vfp4,-vfp4d16,-vfp4d16sp,-vfp4sp" }
attributes #4 = { cold noreturn nounwind }
attributes #5 = { nounwind }

!llvm.dbg.cu = !{!2}
!llvm.module.flags = !{!76, !77, !78, !79, !80, !81, !82}
!llvm.ident = !{!83}

!0 = !DIGlobalVariableExpression(var: !1, expr: !DIExpression())
!1 = distinct !DIGlobalVariable(name: "g_cs_x", scope: !2, file: !30, line: 88, type: !22, isLocal: true, isDefinition: true)
!2 = distinct !DICompileUnit(language: DW_LANG_C11, file: !3, producer: "Debian clang version 19.1.7 (3+b1)", isOptimized: false, runtimeVersion: 0, emissionKind: FullDebug, retainedTypes: !4, globals: !27, splitDebugInlining: false, nameTableKind: None)
!3 = !DIFile(filename: "/opt/libvsync/test/spinlock/clhlock.c", directory: "/opt/dat3m", checksumkind: CSK_MD5, checksum: "e28b935b215fddda58acacba4f97bcb3")
!4 = !{!5, !6, !11, !22}
!5 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: null, size: 32)
!6 = !DIDerivedType(tag: DW_TAG_typedef, name: "vuintptr_t", file: !7, line: 37, baseType: !8)
!7 = !DIFile(filename: "libvsync/include/vsync/vtypes.h", directory: "/opt", checksumkind: CSK_MD5, checksum: "aaa1f2b109e421984c5d277d9f20f032")
!8 = !DIDerivedType(tag: DW_TAG_typedef, name: "uintptr_t", file: !9, line: 85, baseType: !10)
!9 = !DIFile(filename: "/usr/arm-linux-gnueabihf/include/stdint.h", directory: "", checksumkind: CSK_MD5, checksum: "a010b332c1b55b6d664dc31f0502baaf")
!10 = !DIBasicType(name: "unsigned int", size: 32, encoding: DW_ATE_unsigned)
!11 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !12, size: 32)
!12 = !DIDerivedType(tag: DW_TAG_typedef, name: "clh_qnode_t", file: !13, line: 29, baseType: !14)
!13 = !DIFile(filename: "libvsync/include/vsync/spinlock/clhlock.h", directory: "/opt", checksumkind: CSK_MD5, checksum: "fd09c795e1f0b7cd2fc25c355ea8864c")
!14 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "clh_qnode_s", file: !13, line: 27, size: 32, elements: !15)
!15 = !{!16}
!16 = !DIDerivedType(tag: DW_TAG_member, name: "locked", scope: !14, file: !13, line: 28, baseType: !17, size: 32, align: 32)
!17 = !DIDerivedType(tag: DW_TAG_typedef, name: "vatomic32_t", file: !18, line: 35, baseType: !19)
!18 = !DIFile(filename: "libvsync/include/vsync/atomic/internal/types.h", directory: "/opt", checksumkind: CSK_MD5, checksum: "4649bfff29481cecec17d9044409fd19")
!19 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "vatomic32_s", file: !18, line: 33, size: 32, align: 32, elements: !20)
!20 = !{!21}
!21 = !DIDerivedType(tag: DW_TAG_member, name: "_v", scope: !19, file: !18, line: 34, baseType: !22, size: 32)
!22 = !DIDerivedType(tag: DW_TAG_typedef, name: "vuint32_t", file: !7, line: 35, baseType: !23)
!23 = !DIDerivedType(tag: DW_TAG_typedef, name: "uint32_t", file: !24, line: 26, baseType: !25)
!24 = !DIFile(filename: "/usr/arm-linux-gnueabihf/include/bits/stdint-uintn.h", directory: "", checksumkind: CSK_MD5, checksum: "006a4d9ce94ea5734db820ef3fdd4790")
!25 = !DIDerivedType(tag: DW_TAG_typedef, name: "__uint32_t", file: !26, line: 42, baseType: !10)
!26 = !DIFile(filename: "/usr/arm-linux-gnueabihf/include/bits/types.h", directory: "", checksumkind: CSK_MD5, checksum: "0737a53e1b85eab0e0ba9675962d13f4")
!27 = !{!28, !35, !40, !44, !49, !61, !63, !0, !74}
!28 = !DIGlobalVariableExpression(var: !29, expr: !DIExpression())
!29 = distinct !DIGlobalVariable(scope: null, file: !30, line: 100, type: !31, isLocal: true, isDefinition: true)
!30 = !DIFile(filename: "libvsync/include/test/boilerplate/lock.h", directory: "/opt", checksumkind: CSK_MD5, checksum: "d689a6987f72148dad99548d545cde0a")
!31 = !DICompositeType(tag: DW_TAG_array_type, baseType: !32, size: 136, elements: !33)
!32 = !DIBasicType(name: "char", size: 8, encoding: DW_ATE_unsigned_char)
!33 = !{!34}
!34 = !DISubrange(count: 17)
!35 = !DIGlobalVariableExpression(var: !36, expr: !DIExpression())
!36 = distinct !DIGlobalVariable(scope: null, file: !30, line: 100, type: !37, isLocal: true, isDefinition: true)
!37 = !DICompositeType(tag: DW_TAG_array_type, baseType: !32, size: 368, elements: !38)
!38 = !{!39}
!39 = !DISubrange(count: 46)
!40 = !DIGlobalVariableExpression(var: !41, expr: !DIExpression())
!41 = distinct !DIGlobalVariable(scope: null, file: !30, line: 100, type: !42, isLocal: true, isDefinition: true)
!42 = !DICompositeType(tag: DW_TAG_array_type, baseType: !43, size: 136, elements: !33)
!43 = !DIDerivedType(tag: DW_TAG_const_type, baseType: !32)
!44 = !DIGlobalVariableExpression(var: !45, expr: !DIExpression())
!45 = distinct !DIGlobalVariable(scope: null, file: !30, line: 101, type: !46, isLocal: true, isDefinition: true)
!46 = !DICompositeType(tag: DW_TAG_array_type, baseType: !32, size: 176, elements: !47)
!47 = !{!48}
!48 = !DISubrange(count: 22)
!49 = !DIGlobalVariableExpression(var: !50, expr: !DIExpression())
!50 = distinct !DIGlobalVariable(name: "lock", scope: !2, file: !51, line: 13, type: !52, isLocal: false, isDefinition: true)
!51 = !DIFile(filename: "libvsync/test/spinlock/clhlock.c", directory: "/opt", checksumkind: CSK_MD5, checksum: "e28b935b215fddda58acacba4f97bcb3")
!52 = !DIDerivedType(tag: DW_TAG_typedef, name: "clhlock_t", file: !13, line: 41, baseType: !53)
!53 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "clhlock_s", file: !13, line: 38, size: 64, elements: !54)
!54 = !{!55, !60}
!55 = !DIDerivedType(tag: DW_TAG_member, name: "tail", scope: !53, file: !13, line: 39, baseType: !56, size: 32, align: 32)
!56 = !DIDerivedType(tag: DW_TAG_typedef, name: "vatomicptr_t", file: !18, line: 45, baseType: !57)
!57 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "vatomicptr_s", file: !18, line: 43, size: 32, align: 32, elements: !58)
!58 = !{!59}
!59 = !DIDerivedType(tag: DW_TAG_member, name: "_v", scope: !57, file: !18, line: 44, baseType: !5, size: 32)
!60 = !DIDerivedType(tag: DW_TAG_member, name: "initial", scope: !53, file: !13, line: 40, baseType: !12, size: 32, offset: 32)
!61 = !DIGlobalVariableExpression(var: !62, expr: !DIExpression())
!62 = distinct !DIGlobalVariable(name: "initial", scope: !2, file: !51, line: 14, type: !12, isLocal: false, isDefinition: true)
!63 = !DIGlobalVariableExpression(var: !64, expr: !DIExpression())
!64 = distinct !DIGlobalVariable(name: "node", scope: !2, file: !51, line: 15, type: !65, isLocal: false, isDefinition: true)
!65 = !DICompositeType(tag: DW_TAG_array_type, baseType: !66, size: 288, elements: !72)
!66 = !DIDerivedType(tag: DW_TAG_typedef, name: "clh_node_t", file: !13, line: 35, baseType: !67)
!67 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "clh_node_s", file: !13, line: 31, size: 96, elements: !68)
!68 = !{!69, !70, !71}
!69 = !DIDerivedType(tag: DW_TAG_member, name: "pred", scope: !67, file: !13, line: 32, baseType: !11, size: 32)
!70 = !DIDerivedType(tag: DW_TAG_member, name: "qnode", scope: !67, file: !13, line: 33, baseType: !11, size: 32, offset: 32)
!71 = !DIDerivedType(tag: DW_TAG_member, name: "_qnode", scope: !67, file: !13, line: 34, baseType: !12, size: 32, offset: 64)
!72 = !{!73}
!73 = !DISubrange(count: 3)
!74 = !DIGlobalVariableExpression(var: !75, expr: !DIExpression())
!75 = distinct !DIGlobalVariable(name: "g_cs_y", scope: !2, file: !30, line: 89, type: !22, isLocal: true, isDefinition: true)
!76 = !{i32 7, !"Dwarf Version", i32 5}
!77 = !{i32 2, !"Debug Info Version", i32 3}
!78 = !{i32 1, !"wchar_size", i32 4}
!79 = !{i32 1, !"min_enum_size", i32 4}
!80 = !{i32 8, !"PIC Level", i32 2}
!81 = !{i32 7, !"PIE Level", i32 2}
!82 = !{i32 7, !"frame-pointer", i32 2}
!83 = !{!"Debian clang version 19.1.7 (3+b1)"}
!84 = distinct !DISubprogram(name: "post", scope: !30, file: !30, line: 65, type: !85, scopeLine: 66, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !2)
!85 = !DISubroutineType(types: !86)
!86 = !{null}
!87 = !DILocation(line: 67, column: 1, scope: !84)
!88 = distinct !DISubprogram(name: "fini", scope: !30, file: !30, line: 74, type: !85, scopeLine: 75, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !2)
!89 = !DILocation(line: 76, column: 1, scope: !88)
!90 = distinct !DISubprogram(name: "cs", scope: !30, file: !30, line: 92, type: !85, scopeLine: 93, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !2)
!91 = !DILocation(line: 94, column: 11, scope: !90)
!92 = !DILocation(line: 95, column: 11, scope: !90)
!93 = !DILocation(line: 96, column: 1, scope: !90)
!94 = distinct !DISubprogram(name: "check", scope: !30, file: !30, line: 98, type: !85, scopeLine: 99, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !2)
!95 = !DILocation(line: 100, column: 5, scope: !96)
!96 = distinct !DILexicalBlock(scope: !97, file: !30, line: 100, column: 5)
!97 = distinct !DILexicalBlock(scope: !94, file: !30, line: 100, column: 5)
!98 = !DILocation(line: 100, column: 5, scope: !97)
!99 = !DILocation(line: 101, column: 5, scope: !100)
!100 = distinct !DILexicalBlock(scope: !101, file: !30, line: 101, column: 5)
!101 = distinct !DILexicalBlock(scope: !94, file: !30, line: 101, column: 5)
!102 = !DILocation(line: 101, column: 5, scope: !101)
!103 = !DILocation(line: 102, column: 1, scope: !94)
!104 = distinct !DISubprogram(name: "main", scope: !30, file: !30, line: 137, type: !105, scopeLine: 138, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !2, retainedNodes: !108)
!105 = !DISubroutineType(types: !106)
!106 = !{!107}
!107 = !DIBasicType(name: "int", size: 32, encoding: DW_ATE_signed)
!108 = !{}
!109 = !DILocalVariable(name: "t", scope: !104, file: !30, line: 139, type: !110)
!110 = !DICompositeType(tag: DW_TAG_array_type, baseType: !111, size: 96, elements: !72)
!111 = !DIDerivedType(tag: DW_TAG_typedef, name: "pthread_t", file: !112, line: 27, baseType: !113)
!112 = !DIFile(filename: "/usr/arm-linux-gnueabihf/include/bits/pthreadtypes.h", directory: "", checksumkind: CSK_MD5, checksum: "8e06fe5d0f3f3d4ee6a7a8929dd2b809")
!113 = !DIBasicType(name: "unsigned long", size: 32, encoding: DW_ATE_unsigned)
!114 = !DILocation(line: 139, column: 15, scope: !104)
!115 = !DILocation(line: 147, column: 5, scope: !104)
!116 = !DILocation(line: 149, column: 5, scope: !104)
!117 = !DILocalVariable(name: "i", scope: !118, file: !30, line: 150, type: !6)
!118 = distinct !DILexicalBlock(scope: !104, file: !30, line: 150, column: 5)
!119 = !DILocation(line: 150, column: 21, scope: !118)
!120 = !DILocation(line: 150, column: 10, scope: !118)
!121 = !DILocation(line: 150, column: 28, scope: !122)
!122 = distinct !DILexicalBlock(scope: !118, file: !30, line: 150, column: 5)
!123 = !DILocation(line: 150, column: 30, scope: !122)
!124 = !DILocation(line: 150, column: 5, scope: !118)
!125 = !DILocation(line: 151, column: 33, scope: !126)
!126 = distinct !DILexicalBlock(scope: !122, file: !30, line: 150, column: 47)
!127 = !DILocation(line: 151, column: 31, scope: !126)
!128 = !DILocation(line: 151, column: 53, scope: !126)
!129 = !DILocation(line: 151, column: 45, scope: !126)
!130 = !DILocation(line: 151, column: 15, scope: !126)
!131 = !DILocation(line: 152, column: 5, scope: !126)
!132 = !DILocation(line: 150, column: 43, scope: !122)
!133 = !DILocation(line: 150, column: 5, scope: !122)
!134 = distinct !{!134, !124, !135, !136}
!135 = !DILocation(line: 152, column: 5, scope: !118)
!136 = !{!"llvm.loop.mustprogress"}
!137 = !DILocation(line: 154, column: 5, scope: !104)
!138 = !DILocation(line: 156, column: 5, scope: !104)
!139 = !DILocalVariable(name: "i", scope: !140, file: !30, line: 157, type: !6)
!140 = distinct !DILexicalBlock(scope: !104, file: !30, line: 157, column: 5)
!141 = !DILocation(line: 157, column: 21, scope: !140)
!142 = !DILocation(line: 157, column: 10, scope: !140)
!143 = !DILocation(line: 157, column: 28, scope: !144)
!144 = distinct !DILexicalBlock(scope: !140, file: !30, line: 157, column: 5)
!145 = !DILocation(line: 157, column: 30, scope: !144)
!146 = !DILocation(line: 157, column: 5, scope: !140)
!147 = !DILocation(line: 158, column: 30, scope: !148)
!148 = distinct !DILexicalBlock(scope: !144, file: !30, line: 157, column: 47)
!149 = !DILocation(line: 158, column: 28, scope: !148)
!150 = !DILocation(line: 158, column: 15, scope: !148)
!151 = !DILocation(line: 159, column: 5, scope: !148)
!152 = !DILocation(line: 157, column: 43, scope: !144)
!153 = !DILocation(line: 157, column: 5, scope: !144)
!154 = distinct !{!154, !146, !155, !136}
!155 = !DILocation(line: 159, column: 5, scope: !140)
!156 = !DILocation(line: 166, column: 5, scope: !104)
!157 = !DILocation(line: 167, column: 5, scope: !104)
!158 = !DILocation(line: 169, column: 5, scope: !104)
!159 = distinct !DISubprogram(name: "init", scope: !51, file: !51, line: 18, type: !85, scopeLine: 19, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !2, retainedNodes: !108)
!160 = !DILocation(line: 20, column: 5, scope: !159)
!161 = !DILocation(line: 22, column: 5, scope: !159)
!162 = !DILocalVariable(name: "i", scope: !163, file: !51, line: 23, type: !107)
!163 = distinct !DILexicalBlock(scope: !159, file: !51, line: 23, column: 5)
!164 = !DILocation(line: 23, column: 14, scope: !163)
!165 = !DILocation(line: 23, column: 10, scope: !163)
!166 = !DILocation(line: 23, column: 21, scope: !167)
!167 = distinct !DILexicalBlock(scope: !163, file: !51, line: 23, column: 5)
!168 = !DILocation(line: 23, column: 23, scope: !167)
!169 = !DILocation(line: 23, column: 5, scope: !163)
!170 = !DILocation(line: 24, column: 33, scope: !171)
!171 = distinct !DILexicalBlock(scope: !167, file: !51, line: 23, column: 40)
!172 = !DILocation(line: 24, column: 28, scope: !171)
!173 = !DILocation(line: 24, column: 9, scope: !171)
!174 = !DILocation(line: 25, column: 5, scope: !171)
!175 = !DILocation(line: 23, column: 36, scope: !167)
!176 = !DILocation(line: 23, column: 5, scope: !167)
!177 = distinct !{!177, !169, !178, !136}
!178 = !DILocation(line: 25, column: 5, scope: !163)
!179 = !DILocation(line: 26, column: 1, scope: !159)
!180 = distinct !DISubprogram(name: "verification_loop_bound", scope: !181, file: !181, line: 79, type: !182, scopeLine: 80, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2, retainedNodes: !108)
!181 = !DIFile(filename: "libvsync/include/vsync/common/verify.h", directory: "/opt", checksumkind: CSK_MD5, checksum: "692d84b0ec631f75349f61ab8937035c")
!182 = !DISubroutineType(types: !183)
!183 = !{null, !22}
!184 = !DILocalVariable(name: "bound", arg: 1, scope: !180, file: !181, line: 79, type: !22)
!185 = !DILocation(line: 79, column: 35, scope: !180)
!186 = !DILocation(line: 81, column: 27, scope: !180)
!187 = !DILocation(line: 81, column: 5, scope: !180)
!188 = !DILocation(line: 82, column: 1, scope: !180)
!189 = distinct !DISubprogram(name: "run", scope: !30, file: !30, line: 112, type: !190, scopeLine: 113, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2, retainedNodes: !108)
!190 = !DISubroutineType(types: !191)
!191 = !{!5, !5}
!192 = !DILocalVariable(name: "arg", arg: 1, scope: !189, file: !30, line: 112, type: !5)
!193 = !DILocation(line: 112, column: 11, scope: !189)
!194 = !DILocalVariable(name: "tid", scope: !189, file: !30, line: 114, type: !22)
!195 = !DILocation(line: 114, column: 15, scope: !189)
!196 = !DILocation(line: 114, column: 33, scope: !189)
!197 = !DILocation(line: 114, column: 21, scope: !189)
!198 = !DILocation(line: 118, column: 5, scope: !189)
!199 = !DILocalVariable(name: "i", scope: !200, file: !30, line: 119, type: !107)
!200 = distinct !DILexicalBlock(scope: !189, file: !30, line: 119, column: 5)
!201 = !DILocation(line: 119, column: 14, scope: !200)
!202 = !DILocation(line: 119, column: 10, scope: !200)
!203 = !DILocation(line: 119, column: 21, scope: !204)
!204 = distinct !DILexicalBlock(scope: !200, file: !30, line: 119, column: 5)
!205 = !DILocation(line: 119, column: 23, scope: !204)
!206 = !DILocation(line: 119, column: 28, scope: !204)
!207 = !DILocation(line: 119, column: 31, scope: !204)
!208 = !DILocation(line: 0, scope: !204)
!209 = !DILocation(line: 119, column: 5, scope: !200)
!210 = !DILocation(line: 123, column: 9, scope: !211)
!211 = distinct !DILexicalBlock(scope: !204, file: !30, line: 119, column: 63)
!212 = !DILocalVariable(name: "j", scope: !213, file: !30, line: 124, type: !107)
!213 = distinct !DILexicalBlock(scope: !211, file: !30, line: 124, column: 9)
!214 = !DILocation(line: 124, column: 18, scope: !213)
!215 = !DILocation(line: 124, column: 14, scope: !213)
!216 = !DILocation(line: 124, column: 25, scope: !217)
!217 = distinct !DILexicalBlock(scope: !213, file: !30, line: 124, column: 9)
!218 = !DILocation(line: 124, column: 27, scope: !217)
!219 = !DILocation(line: 124, column: 32, scope: !217)
!220 = !DILocation(line: 124, column: 35, scope: !217)
!221 = !DILocation(line: 0, scope: !217)
!222 = !DILocation(line: 124, column: 9, scope: !213)
!223 = !DILocation(line: 125, column: 21, scope: !224)
!224 = distinct !DILexicalBlock(scope: !217, file: !30, line: 124, column: 67)
!225 = !DILocation(line: 125, column: 13, scope: !224)
!226 = !DILocation(line: 126, column: 13, scope: !224)
!227 = !DILocation(line: 127, column: 9, scope: !224)
!228 = !DILocation(line: 124, column: 63, scope: !217)
!229 = !DILocation(line: 124, column: 9, scope: !217)
!230 = distinct !{!230, !222, !231, !136}
!231 = !DILocation(line: 127, column: 9, scope: !213)
!232 = !DILocation(line: 128, column: 9, scope: !211)
!233 = !DILocalVariable(name: "j", scope: !234, file: !30, line: 129, type: !107)
!234 = distinct !DILexicalBlock(scope: !211, file: !30, line: 129, column: 9)
!235 = !DILocation(line: 129, column: 18, scope: !234)
!236 = !DILocation(line: 129, column: 14, scope: !234)
!237 = !DILocation(line: 129, column: 25, scope: !238)
!238 = distinct !DILexicalBlock(scope: !234, file: !30, line: 129, column: 9)
!239 = !DILocation(line: 129, column: 27, scope: !238)
!240 = !DILocation(line: 129, column: 32, scope: !238)
!241 = !DILocation(line: 129, column: 35, scope: !238)
!242 = !DILocation(line: 0, scope: !238)
!243 = !DILocation(line: 129, column: 9, scope: !234)
!244 = !DILocation(line: 130, column: 21, scope: !245)
!245 = distinct !DILexicalBlock(scope: !238, file: !30, line: 129, column: 67)
!246 = !DILocation(line: 130, column: 13, scope: !245)
!247 = !DILocation(line: 131, column: 9, scope: !245)
!248 = !DILocation(line: 129, column: 63, scope: !238)
!249 = !DILocation(line: 129, column: 9, scope: !238)
!250 = distinct !{!250, !243, !251, !136}
!251 = !DILocation(line: 131, column: 9, scope: !234)
!252 = !DILocation(line: 132, column: 5, scope: !211)
!253 = !DILocation(line: 119, column: 59, scope: !204)
!254 = !DILocation(line: 119, column: 5, scope: !204)
!255 = distinct !{!255, !209, !256, !136}
!256 = !DILocation(line: 132, column: 5, scope: !200)
!257 = !DILocation(line: 133, column: 5, scope: !189)
!258 = distinct !DISubprogram(name: "clhlock_init", scope: !13, file: !13, line: 61, type: !259, scopeLine: 62, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2, retainedNodes: !108)
!259 = !DISubroutineType(types: !260)
!260 = !{null, !261}
!261 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !52, size: 32)
!262 = !DILocalVariable(name: "lock", arg: 1, scope: !258, file: !13, line: 61, type: !261)
!263 = !DILocation(line: 61, column: 25, scope: !258)
!264 = !DILocation(line: 63, column: 21, scope: !258)
!265 = !DILocation(line: 63, column: 27, scope: !258)
!266 = !DILocation(line: 63, column: 35, scope: !258)
!267 = !DILocation(line: 63, column: 5, scope: !258)
!268 = !DILocation(line: 64, column: 22, scope: !258)
!269 = !DILocation(line: 64, column: 28, scope: !258)
!270 = !DILocation(line: 64, column: 35, scope: !258)
!271 = !DILocation(line: 64, column: 41, scope: !258)
!272 = !DILocation(line: 64, column: 5, scope: !258)
!273 = !DILocation(line: 65, column: 1, scope: !258)
!274 = distinct !DISubprogram(name: "clhlock_node_init", scope: !13, file: !13, line: 49, type: !275, scopeLine: 50, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2, retainedNodes: !108)
!275 = !DISubroutineType(types: !276)
!276 = !{null, !277}
!277 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !66, size: 32)
!278 = !DILocalVariable(name: "node", arg: 1, scope: !274, file: !13, line: 49, type: !277)
!279 = !DILocation(line: 49, column: 31, scope: !274)
!280 = !DILocation(line: 51, column: 21, scope: !274)
!281 = !DILocation(line: 51, column: 27, scope: !274)
!282 = !DILocation(line: 51, column: 34, scope: !274)
!283 = !DILocation(line: 51, column: 5, scope: !274)
!284 = !DILocation(line: 52, column: 20, scope: !274)
!285 = !DILocation(line: 52, column: 26, scope: !274)
!286 = !DILocation(line: 52, column: 5, scope: !274)
!287 = !DILocation(line: 52, column: 11, scope: !274)
!288 = !DILocation(line: 52, column: 17, scope: !274)
!289 = !DILocation(line: 53, column: 5, scope: !274)
!290 = !DILocation(line: 53, column: 11, scope: !274)
!291 = !DILocation(line: 53, column: 17, scope: !274)
!292 = !DILocation(line: 54, column: 1, scope: !274)
!293 = distinct !DISubprogram(name: "acquire", scope: !51, file: !51, line: 29, type: !182, scopeLine: 30, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !2, retainedNodes: !108)
!294 = !DILocalVariable(name: "tid", arg: 1, scope: !293, file: !51, line: 29, type: !22)
!295 = !DILocation(line: 29, column: 19, scope: !293)
!296 = !DILocation(line: 31, column: 34, scope: !293)
!297 = !DILocation(line: 31, column: 29, scope: !293)
!298 = !DILocation(line: 31, column: 5, scope: !293)
!299 = !DILocation(line: 32, column: 1, scope: !293)
!300 = distinct !DISubprogram(name: "clhlock_acquire", scope: !13, file: !13, line: 75, type: !301, scopeLine: 76, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2, retainedNodes: !108)
!301 = !DISubroutineType(types: !302)
!302 = !{null, !261, !277}
!303 = !DILocalVariable(name: "lock", arg: 1, scope: !300, file: !13, line: 75, type: !261)
!304 = !DILocation(line: 75, column: 28, scope: !300)
!305 = !DILocalVariable(name: "node", arg: 2, scope: !300, file: !13, line: 75, type: !277)
!306 = !DILocation(line: 75, column: 46, scope: !300)
!307 = !DILocation(line: 78, column: 26, scope: !300)
!308 = !DILocation(line: 78, column: 32, scope: !300)
!309 = !DILocation(line: 78, column: 39, scope: !300)
!310 = !DILocation(line: 78, column: 5, scope: !300)
!311 = !DILocation(line: 83, column: 50, scope: !300)
!312 = !DILocation(line: 83, column: 56, scope: !300)
!313 = !DILocation(line: 83, column: 62, scope: !300)
!314 = !DILocation(line: 83, column: 68, scope: !300)
!315 = !DILocation(line: 83, column: 33, scope: !300)
!316 = !DILocation(line: 83, column: 5, scope: !300)
!317 = !DILocation(line: 83, column: 11, scope: !300)
!318 = !DILocation(line: 83, column: 16, scope: !300)
!319 = !DILocation(line: 86, column: 29, scope: !300)
!320 = !DILocation(line: 86, column: 35, scope: !300)
!321 = !DILocation(line: 86, column: 41, scope: !300)
!322 = !DILocation(line: 86, column: 5, scope: !300)
!323 = !DILocation(line: 89, column: 1, scope: !300)
!324 = distinct !DISubprogram(name: "release", scope: !51, file: !51, line: 35, type: !182, scopeLine: 36, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !2, retainedNodes: !108)
!325 = !DILocalVariable(name: "tid", arg: 1, scope: !324, file: !51, line: 35, type: !22)
!326 = !DILocation(line: 35, column: 19, scope: !324)
!327 = !DILocation(line: 37, column: 34, scope: !324)
!328 = !DILocation(line: 37, column: 29, scope: !324)
!329 = !DILocation(line: 37, column: 5, scope: !324)
!330 = !DILocation(line: 38, column: 1, scope: !324)
!331 = distinct !DISubprogram(name: "clhlock_release", scope: !13, file: !13, line: 99, type: !301, scopeLine: 100, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2, retainedNodes: !108)
!332 = !DILocalVariable(name: "lock", arg: 1, scope: !331, file: !13, line: 99, type: !261)
!333 = !DILocation(line: 99, column: 28, scope: !331)
!334 = !DILocalVariable(name: "node", arg: 2, scope: !331, file: !13, line: 99, type: !277)
!335 = !DILocation(line: 99, column: 46, scope: !331)
!336 = !DILocation(line: 102, column: 26, scope: !331)
!337 = !DILocation(line: 102, column: 32, scope: !331)
!338 = !DILocation(line: 102, column: 39, scope: !331)
!339 = !DILocation(line: 102, column: 5, scope: !331)
!340 = !DILocation(line: 105, column: 19, scope: !331)
!341 = !DILocation(line: 105, column: 25, scope: !331)
!342 = !DILocation(line: 105, column: 5, scope: !331)
!343 = !DILocation(line: 105, column: 11, scope: !331)
!344 = !DILocation(line: 105, column: 17, scope: !331)
!345 = !DILocation(line: 107, column: 5, scope: !331)
!346 = !DILocation(line: 107, column: 5, scope: !347)
!347 = distinct !DILexicalBlock(scope: !331, file: !13, line: 107, column: 5)
!348 = !DILocation(line: 107, column: 5, scope: !349)
!349 = distinct !DILexicalBlock(scope: !347, file: !13, line: 107, column: 5)
!350 = !DILocation(line: 107, column: 5, scope: !351)
!351 = distinct !DILexicalBlock(scope: !349, file: !13, line: 107, column: 5)
!352 = !DILocation(line: 108, column: 1, scope: !331)
!353 = distinct !DISubprogram(name: "vatomic32_init", scope: !354, file: !354, line: 4190, type: !355, scopeLine: 4191, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2, retainedNodes: !108)
!354 = !DIFile(filename: "libvsync/include/vsync/atomic/internal/fallback.h", directory: "/opt", checksumkind: CSK_MD5, checksum: "c23435a61c20c52067ad3a797590fbbd")
!355 = !DISubroutineType(types: !356)
!356 = !{null, !357, !22}
!357 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !17, size: 32)
!358 = !DILocalVariable(name: "a", arg: 1, scope: !353, file: !354, line: 4190, type: !357)
!359 = !DILocation(line: 4190, column: 29, scope: !353)
!360 = !DILocalVariable(name: "v", arg: 2, scope: !353, file: !354, line: 4190, type: !22)
!361 = !DILocation(line: 4190, column: 42, scope: !353)
!362 = !DILocation(line: 4192, column: 21, scope: !353)
!363 = !DILocation(line: 4192, column: 24, scope: !353)
!364 = !DILocation(line: 4192, column: 5, scope: !353)
!365 = !DILocation(line: 4193, column: 1, scope: !353)
!366 = distinct !DISubprogram(name: "vatomicptr_init", scope: !354, file: !354, line: 4223, type: !367, scopeLine: 4224, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2, retainedNodes: !108)
!367 = !DISubroutineType(types: !368)
!368 = !{null, !369, !5}
!369 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !56, size: 32)
!370 = !DILocalVariable(name: "a", arg: 1, scope: !366, file: !354, line: 4223, type: !369)
!371 = !DILocation(line: 4223, column: 31, scope: !366)
!372 = !DILocalVariable(name: "v", arg: 2, scope: !366, file: !354, line: 4223, type: !5)
!373 = !DILocation(line: 4223, column: 40, scope: !366)
!374 = !DILocation(line: 4225, column: 22, scope: !366)
!375 = !DILocation(line: 4225, column: 25, scope: !366)
!376 = !DILocation(line: 4225, column: 5, scope: !366)
!377 = !DILocation(line: 4226, column: 1, scope: !366)
!378 = distinct !DISubprogram(name: "vatomic32_write", scope: !379, file: !379, line: 433, type: !355, scopeLine: 434, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2, retainedNodes: !108)
!379 = !DIFile(filename: "libvsync/include/vsync/atomic/internal/builtins.h", directory: "/opt", checksumkind: CSK_MD5, checksum: "e869ed6c255b7830945962ef2e0d4533")
!380 = !DILocalVariable(name: "a", arg: 1, scope: !378, file: !379, line: 433, type: !357)
!381 = !DILocation(line: 433, column: 30, scope: !378)
!382 = !DILocalVariable(name: "v", arg: 2, scope: !378, file: !379, line: 433, type: !22)
!383 = !DILocation(line: 433, column: 43, scope: !378)
!384 = !DILocation(line: 435, column: 5, scope: !378)
!385 = !{i64 2147942568}
!386 = !DILocation(line: 436, column: 23, scope: !378)
!387 = !DILocation(line: 436, column: 26, scope: !378)
!388 = !DILocation(line: 436, column: 30, scope: !378)
!389 = !DILocation(line: 436, column: 5, scope: !378)
!390 = !DILocation(line: 437, column: 5, scope: !378)
!391 = !{i64 2147942614}
!392 = !DILocation(line: 438, column: 1, scope: !378)
!393 = distinct !DISubprogram(name: "vatomicptr_write", scope: !379, file: !379, line: 550, type: !367, scopeLine: 551, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2, retainedNodes: !108)
!394 = !DILocalVariable(name: "a", arg: 1, scope: !393, file: !379, line: 550, type: !369)
!395 = !DILocation(line: 550, column: 32, scope: !393)
!396 = !DILocalVariable(name: "v", arg: 2, scope: !393, file: !379, line: 550, type: !5)
!397 = !DILocation(line: 550, column: 41, scope: !393)
!398 = !DILocation(line: 552, column: 5, scope: !393)
!399 = !{i64 2147943324}
!400 = !DILocation(line: 553, column: 23, scope: !393)
!401 = !DILocation(line: 553, column: 26, scope: !393)
!402 = !DILocation(line: 553, column: 30, scope: !393)
!403 = !DILocation(line: 553, column: 5, scope: !393)
!404 = !DILocation(line: 554, column: 5, scope: !393)
!405 = !{i64 2147943370}
!406 = !DILocation(line: 555, column: 1, scope: !393)
!407 = distinct !DISubprogram(name: "vatomic32_write_rlx", scope: !379, file: !379, line: 459, type: !355, scopeLine: 460, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2, retainedNodes: !108)
!408 = !DILocalVariable(name: "a", arg: 1, scope: !407, file: !379, line: 459, type: !357)
!409 = !DILocation(line: 459, column: 34, scope: !407)
!410 = !DILocalVariable(name: "v", arg: 2, scope: !407, file: !379, line: 459, type: !22)
!411 = !DILocation(line: 459, column: 47, scope: !407)
!412 = !DILocation(line: 461, column: 5, scope: !407)
!413 = !{i64 2147942736}
!414 = !DILocation(line: 462, column: 23, scope: !407)
!415 = !DILocation(line: 462, column: 26, scope: !407)
!416 = !DILocation(line: 462, column: 30, scope: !407)
!417 = !DILocation(line: 462, column: 5, scope: !407)
!418 = !DILocation(line: 463, column: 5, scope: !407)
!419 = !{i64 2147942782}
!420 = !DILocation(line: 464, column: 1, scope: !407)
!421 = distinct !DISubprogram(name: "vatomicptr_xchg", scope: !379, file: !379, line: 893, type: !422, scopeLine: 894, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2, retainedNodes: !108)
!422 = !DISubroutineType(types: !423)
!423 = !{!5, !369, !5}
!424 = !DILocalVariable(name: "a", arg: 1, scope: !421, file: !379, line: 893, type: !369)
!425 = !DILocation(line: 893, column: 31, scope: !421)
!426 = !DILocalVariable(name: "v", arg: 2, scope: !421, file: !379, line: 893, type: !5)
!427 = !DILocation(line: 893, column: 40, scope: !421)
!428 = !DILocation(line: 895, column: 5, scope: !421)
!429 = !{i64 2147945256}
!430 = !DILocalVariable(name: "tmp", scope: !421, file: !379, line: 896, type: !5)
!431 = !DILocation(line: 896, column: 11, scope: !421)
!432 = !DILocation(line: 897, column: 10, scope: !421)
!433 = !DILocation(line: 897, column: 13, scope: !421)
!434 = !DILocation(line: 897, column: 25, scope: !421)
!435 = !DILocation(line: 896, column: 25, scope: !421)
!436 = !DILocation(line: 898, column: 5, scope: !421)
!437 = !{i64 2147945302}
!438 = !DILocation(line: 899, column: 12, scope: !421)
!439 = !DILocation(line: 899, column: 5, scope: !421)
!440 = distinct !DISubprogram(name: "vatomic32_await_eq_acq", scope: !354, file: !354, line: 4390, type: !441, scopeLine: 4391, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2, retainedNodes: !108)
!441 = !DISubroutineType(types: !442)
!442 = !{!22, !357, !22}
!443 = !DILocalVariable(name: "a", arg: 1, scope: !440, file: !354, line: 4390, type: !357)
!444 = !DILocation(line: 4390, column: 37, scope: !440)
!445 = !DILocalVariable(name: "c", arg: 2, scope: !440, file: !354, line: 4390, type: !22)
!446 = !DILocation(line: 4390, column: 50, scope: !440)
!447 = !DILocalVariable(name: "ret", scope: !440, file: !354, line: 4392, type: !22)
!448 = !DILocation(line: 4392, column: 15, scope: !440)
!449 = !DILocation(line: 4392, column: 21, scope: !440)
!450 = !DILocalVariable(name: "o", scope: !440, file: !354, line: 4393, type: !22)
!451 = !DILocation(line: 4393, column: 15, scope: !440)
!452 = !DILocation(line: 4394, column: 5, scope: !453)
!453 = distinct !DILexicalBlock(scope: !440, file: !354, line: 4394, column: 5)
!454 = !DILocation(line: 4394, column: 5, scope: !455)
!455 = distinct !DILexicalBlock(scope: !453, file: !354, line: 4394, column: 5)
!456 = !DILocation(line: 4395, column: 9, scope: !457)
!457 = distinct !DILexicalBlock(scope: !455, file: !354, line: 4394, column: 52)
!458 = !DILocation(line: 4395, column: 9, scope: !459)
!459 = distinct !DILexicalBlock(scope: !457, file: !354, line: 4395, column: 9)
!460 = !DILocation(line: 4396, column: 15, scope: !457)
!461 = !DILocation(line: 4396, column: 13, scope: !457)
!462 = !DILocation(line: 4397, column: 5, scope: !457)
!463 = distinct !{!463, !452, !464, !136}
!464 = !DILocation(line: 4397, column: 5, scope: !453)
!465 = !DILocation(line: 4398, column: 12, scope: !440)
!466 = !DILocation(line: 4398, column: 5, scope: !440)
!467 = distinct !DISubprogram(name: "verification_loop_begin", scope: !181, file: !181, line: 28, type: !85, scopeLine: 29, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2)
!468 = !DILocation(line: 31, column: 1, scope: !467)
!469 = distinct !DISubprogram(name: "verification_spin_start", scope: !181, file: !181, line: 33, type: !85, scopeLine: 34, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2)
!470 = !DILocation(line: 36, column: 1, scope: !469)
!471 = distinct !DISubprogram(name: "vatomic32_read_acq", scope: !379, file: !379, line: 186, type: !472, scopeLine: 187, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2, retainedNodes: !108)
!472 = !DISubroutineType(types: !473)
!473 = !{!22, !357}
!474 = !DILocalVariable(name: "a", arg: 1, scope: !471, file: !379, line: 186, type: !357)
!475 = !DILocation(line: 186, column: 33, scope: !471)
!476 = !DILocation(line: 188, column: 5, scope: !471)
!477 = !{i64 2147941140}
!478 = !DILocalVariable(name: "tmp", scope: !471, file: !379, line: 189, type: !22)
!479 = !DILocation(line: 189, column: 15, scope: !471)
!480 = !DILocation(line: 190, column: 10, scope: !471)
!481 = !DILocation(line: 190, column: 13, scope: !471)
!482 = !DILocation(line: 189, column: 32, scope: !471)
!483 = !DILocation(line: 191, column: 5, scope: !471)
!484 = !{i64 2147941186}
!485 = !DILocation(line: 192, column: 12, scope: !471)
!486 = !DILocation(line: 192, column: 5, scope: !471)
!487 = distinct !DISubprogram(name: "verification_spin_end", scope: !181, file: !181, line: 38, type: !488, scopeLine: 39, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2, retainedNodes: !108)
!488 = !DISubroutineType(types: !489)
!489 = !{null, !107}
!490 = !DILocalVariable(name: "v", arg: 1, scope: !487, file: !181, line: 38, type: !107)
!491 = !DILocation(line: 38, column: 27, scope: !487)
!492 = !DILocation(line: 41, column: 1, scope: !487)
!493 = distinct !DISubprogram(name: "vatomic32_write_rel", scope: !379, file: !379, line: 446, type: !355, scopeLine: 447, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2, retainedNodes: !108)
!494 = !DILocalVariable(name: "a", arg: 1, scope: !493, file: !379, line: 446, type: !357)
!495 = !DILocation(line: 446, column: 34, scope: !493)
!496 = !DILocalVariable(name: "v", arg: 2, scope: !493, file: !379, line: 446, type: !22)
!497 = !DILocation(line: 446, column: 47, scope: !493)
!498 = !DILocation(line: 448, column: 5, scope: !493)
!499 = !{i64 2147942652}
!500 = !DILocation(line: 449, column: 23, scope: !493)
!501 = !DILocation(line: 449, column: 26, scope: !493)
!502 = !DILocation(line: 449, column: 30, scope: !493)
!503 = !DILocation(line: 449, column: 5, scope: !493)
!504 = !DILocation(line: 450, column: 5, scope: !493)
!505 = !{i64 2147942698}
!506 = !DILocation(line: 451, column: 1, scope: !493)
