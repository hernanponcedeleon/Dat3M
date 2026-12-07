; ModuleID = '/opt/libvsync/test/spinlock/rwlock.c'
source_filename = "/opt/libvsync/test/spinlock/rwlock.c"
target datalayout = "e-m:e-p:32:32-Fi8-i64:64-v128:64:128-a:0:32-n32-S64"
target triple = "armv7-unknown-linux-gnueabihf"

%struct.rwlock_s = type { i32, %struct.vatomic32_s, %struct.semaphore_s }
%struct.vatomic32_s = type { i32 }
%struct.semaphore_s = type { %struct.vatomic32_s }

@g_cs_x = internal global i32 0, align 4, !dbg !0
@g_cs_y = internal global i32 0, align 4, !dbg !73
@.str = private unnamed_addr constant [25 x i8] c"g_cs_x and g_cs_y differ\00", align 1, !dbg !17
@.str.1 = private unnamed_addr constant [32 x i8] c"a && \22g_cs_x and g_cs_y differ\22\00", align 1, !dbg !24
@.str.2 = private unnamed_addr constant [55 x i8] c"/opt/libvsync/include/test/boilerplate/reader_writer.h\00", align 1, !dbg !29
@__PRETTY_FUNCTION__.reader_cs = private unnamed_addr constant [26 x i8] c"void reader_cs(vuint32_t)\00", align 1, !dbg !34
@.str.3 = private unnamed_addr constant [17 x i8] c"g_cs_x == g_cs_y\00", align 1, !dbg !40
@__PRETTY_FUNCTION__.check = private unnamed_addr constant [17 x i8] c"void check(void)\00", align 1, !dbg !45
@.str.4 = private unnamed_addr constant [12 x i8] c"g_cs_x == 2\00", align 1, !dbg !48
@lock = dso_local global %struct.rwlock_s { i32 1073741824, %struct.vatomic32_s zeroinitializer, %struct.semaphore_s { %struct.vatomic32_s { i32 1073741824 } } }, align 4, !dbg !53

; Function Attrs: noinline nounwind optnone
define dso_local void @init() #0 !dbg !83 {
  ret void, !dbg !86
}

; Function Attrs: noinline nounwind optnone
define dso_local void @post() #0 !dbg !87 {
  ret void, !dbg !88
}

; Function Attrs: noinline nounwind optnone
define dso_local void @fini() #0 !dbg !89 {
  ret void, !dbg !90
}

; Function Attrs: noinline nounwind optnone
define dso_local void @writer_cs(i32 noundef %0) #0 !dbg !91 {
  %2 = alloca i32, align 4
  store i32 %0, ptr %2, align 4
    #dbg_declare(ptr %2, !95, !DIExpression(), !96)
  br label %3, !dbg !97

3:                                                ; preds = %1
  br label %4, !dbg !98

4:                                                ; preds = %3
  %5 = load i32, ptr %2, align 4, !dbg !100
  br label %6, !dbg !100

6:                                                ; preds = %4
  br label %7, !dbg !102

7:                                                ; preds = %6
  br label %8, !dbg !100

8:                                                ; preds = %7
  br label %9, !dbg !98

9:                                                ; preds = %8
  %10 = load i32, ptr @g_cs_x, align 4, !dbg !104
  %11 = add i32 %10, 1, !dbg !104
  store i32 %11, ptr @g_cs_x, align 4, !dbg !104
  %12 = load i32, ptr @g_cs_y, align 4, !dbg !105
  %13 = add i32 %12, 1, !dbg !105
  store i32 %13, ptr @g_cs_y, align 4, !dbg !105
  ret void, !dbg !106
}

; Function Attrs: noinline nounwind optnone
define dso_local void @reader_cs(i32 noundef %0) #0 !dbg !107 {
  %2 = alloca i32, align 4
  %3 = alloca i32, align 4
  store i32 %0, ptr %2, align 4
    #dbg_declare(ptr %2, !108, !DIExpression(), !109)
  br label %4, !dbg !110

4:                                                ; preds = %1
  br label %5, !dbg !111

5:                                                ; preds = %4
  %6 = load i32, ptr %2, align 4, !dbg !113
  br label %7, !dbg !113

7:                                                ; preds = %5
  br label %8, !dbg !115

8:                                                ; preds = %7
  br label %9, !dbg !113

9:                                                ; preds = %8
  br label %10, !dbg !111

10:                                               ; preds = %9
    #dbg_declare(ptr %3, !117, !DIExpression(), !118)
  %11 = load i32, ptr @g_cs_x, align 4, !dbg !119
  %12 = load i32, ptr @g_cs_y, align 4, !dbg !120
  %13 = icmp eq i32 %11, %12, !dbg !121
  %14 = zext i1 %13 to i32, !dbg !121
  store i32 %14, ptr %3, align 4, !dbg !118
  %15 = load i32, ptr %3, align 4, !dbg !122
  %16 = icmp ne i32 %15, 0, !dbg !122
  br i1 %16, label %17, label %19, !dbg !122

17:                                               ; preds = %10
  br i1 true, label %18, label %19, !dbg !125

18:                                               ; preds = %17
  br label %20, !dbg !125

19:                                               ; preds = %17, %10
  call void @__assert_fail(ptr noundef @.str.1, ptr noundef @.str.2, i32 noundef 122, ptr noundef @__PRETTY_FUNCTION__.reader_cs) #4, !dbg !122
  unreachable, !dbg !122

20:                                               ; preds = %18
  ret void, !dbg !126
}

; Function Attrs: cold noreturn nounwind
declare void @__assert_fail(ptr noundef, ptr noundef, i32 noundef, ptr noundef) #1

; Function Attrs: noinline nounwind optnone
define dso_local void @check() #0 !dbg !127 {
  %1 = load i32, ptr @g_cs_x, align 4, !dbg !128
  %2 = load i32, ptr @g_cs_y, align 4, !dbg !128
  %3 = icmp eq i32 %1, %2, !dbg !128
  br i1 %3, label %4, label %5, !dbg !131

4:                                                ; preds = %0
  br label %6, !dbg !131

5:                                                ; preds = %0
  call void @__assert_fail(ptr noundef @.str.3, ptr noundef @.str.2, i32 noundef 127, ptr noundef @__PRETTY_FUNCTION__.check) #4, !dbg !128
  unreachable, !dbg !128

6:                                                ; preds = %4
  %7 = load i32, ptr @g_cs_x, align 4, !dbg !132
  %8 = icmp eq i32 %7, 2, !dbg !132
  br i1 %8, label %9, label %10, !dbg !135

9:                                                ; preds = %6
  br label %11, !dbg !135

10:                                               ; preds = %6
  call void @__assert_fail(ptr noundef @.str.4, ptr noundef @.str.2, i32 noundef 128, ptr noundef @__PRETTY_FUNCTION__.check) #4, !dbg !132
  unreachable, !dbg !132

11:                                               ; preds = %9
  ret void, !dbg !136
}

; Function Attrs: noinline nounwind optnone
define dso_local i32 @main() #0 !dbg !137 {
  %1 = alloca i32, align 4
  %2 = alloca [3 x i32], align 4
  %3 = alloca i32, align 4
  %4 = alloca i32, align 4
  %5 = alloca i32, align 4
  store i32 0, ptr %1, align 4
    #dbg_declare(ptr %2, !141, !DIExpression(), !148)
  call void @init(), !dbg !149
  call void @verification_loop_bound(i32 noundef 3), !dbg !150
    #dbg_declare(ptr %3, !151, !DIExpression(), !153)
  store i32 0, ptr %3, align 4, !dbg !153
  br label %6, !dbg !154

6:                                                ; preds = %15, %0
  %7 = load i32, ptr %3, align 4, !dbg !155
  %8 = icmp ult i32 %7, 2, !dbg !157
  br i1 %8, label %9, label %18, !dbg !158

9:                                                ; preds = %6
  %10 = load i32, ptr %3, align 4, !dbg !159
  %11 = getelementptr inbounds [3 x i32], ptr %2, i32 0, i32 %10, !dbg !161
  %12 = load i32, ptr %3, align 4, !dbg !162
  %13 = inttoptr i32 %12 to ptr, !dbg !163
  %14 = call i32 @pthread_create(ptr noundef %11, ptr noundef null, ptr noundef @writer, ptr noundef %13) #5, !dbg !164
  br label %15, !dbg !165

15:                                               ; preds = %9
  %16 = load i32, ptr %3, align 4, !dbg !166
  %17 = add i32 %16, 1, !dbg !166
  store i32 %17, ptr %3, align 4, !dbg !166
  br label %6, !dbg !167, !llvm.loop !168

18:                                               ; preds = %6
  call void @verification_loop_bound(i32 noundef 4), !dbg !171
    #dbg_declare(ptr %4, !172, !DIExpression(), !174)
  store i32 2, ptr %4, align 4, !dbg !174
  br label %19, !dbg !175

19:                                               ; preds = %28, %18
  %20 = load i32, ptr %4, align 4, !dbg !176
  %21 = icmp ult i32 %20, 3, !dbg !178
  br i1 %21, label %22, label %31, !dbg !179

22:                                               ; preds = %19
  %23 = load i32, ptr %4, align 4, !dbg !180
  %24 = getelementptr inbounds [3 x i32], ptr %2, i32 0, i32 %23, !dbg !182
  %25 = load i32, ptr %4, align 4, !dbg !183
  %26 = inttoptr i32 %25 to ptr, !dbg !184
  %27 = call i32 @pthread_create(ptr noundef %24, ptr noundef null, ptr noundef @reader, ptr noundef %26) #5, !dbg !185
  br label %28, !dbg !186

28:                                               ; preds = %22
  %29 = load i32, ptr %4, align 4, !dbg !187
  %30 = add i32 %29, 1, !dbg !187
  store i32 %30, ptr %4, align 4, !dbg !187
  br label %19, !dbg !188, !llvm.loop !189

31:                                               ; preds = %19
  call void @post(), !dbg !191
  call void @verification_loop_bound(i32 noundef 4), !dbg !192
    #dbg_declare(ptr %5, !193, !DIExpression(), !195)
  store i32 0, ptr %5, align 4, !dbg !195
  br label %32, !dbg !196

32:                                               ; preds = %40, %31
  %33 = load i32, ptr %5, align 4, !dbg !197
  %34 = icmp ult i32 %33, 3, !dbg !199
  br i1 %34, label %35, label %43, !dbg !200

35:                                               ; preds = %32
  %36 = load i32, ptr %5, align 4, !dbg !201
  %37 = getelementptr inbounds [3 x i32], ptr %2, i32 0, i32 %36, !dbg !203
  %38 = load i32, ptr %37, align 4, !dbg !203
  %39 = call i32 @pthread_join(i32 noundef %38, ptr noundef null), !dbg !204
  br label %40, !dbg !205

40:                                               ; preds = %35
  %41 = load i32, ptr %5, align 4, !dbg !206
  %42 = add i32 %41, 1, !dbg !206
  store i32 %42, ptr %5, align 4, !dbg !206
  br label %32, !dbg !207, !llvm.loop !208

43:                                               ; preds = %32
  call void @check(), !dbg !210
  call void @fini(), !dbg !211
  ret i32 0, !dbg !212
}

; Function Attrs: noinline nounwind optnone
define internal void @verification_loop_bound(i32 noundef %0) #0 !dbg !213 {
  %2 = alloca i32, align 4
  store i32 %0, ptr %2, align 4
    #dbg_declare(ptr %2, !215, !DIExpression(), !216)
  %3 = load i32, ptr %2, align 4, !dbg !217
  call void @__VERIFIER_loop_bound(i32 noundef %3), !dbg !218
  ret void, !dbg !219
}

; Function Attrs: nounwind
declare i32 @pthread_create(ptr noundef, ptr noundef, ptr noundef, ptr noundef) #2

; Function Attrs: noinline nounwind optnone
define internal ptr @writer(ptr noundef %0) #0 !dbg !220 {
  %2 = alloca ptr, align 4
  %3 = alloca i32, align 4
  store ptr %0, ptr %2, align 4
    #dbg_declare(ptr %2, !223, !DIExpression(), !224)
    #dbg_declare(ptr %3, !225, !DIExpression(), !226)
  %4 = load ptr, ptr %2, align 4, !dbg !227
  %5 = ptrtoint ptr %4 to i32, !dbg !228
  store i32 %5, ptr %3, align 4, !dbg !226
  %6 = load i32, ptr %3, align 4, !dbg !229
  call void @writer_acquire(i32 noundef %6), !dbg !230
  %7 = load i32, ptr %3, align 4, !dbg !231
  call void @writer_cs(i32 noundef %7), !dbg !232
  %8 = load i32, ptr %3, align 4, !dbg !233
  call void @writer_release(i32 noundef %8), !dbg !234
  ret ptr null, !dbg !235
}

; Function Attrs: noinline nounwind optnone
define internal ptr @reader(ptr noundef %0) #0 !dbg !236 {
  %2 = alloca ptr, align 4
  %3 = alloca i32, align 4
  store ptr %0, ptr %2, align 4
    #dbg_declare(ptr %2, !237, !DIExpression(), !238)
    #dbg_declare(ptr %3, !239, !DIExpression(), !240)
  %4 = load ptr, ptr %2, align 4, !dbg !241
  %5 = ptrtoint ptr %4 to i32, !dbg !242
  store i32 %5, ptr %3, align 4, !dbg !240
  %6 = load i32, ptr %3, align 4, !dbg !243
  call void @reader_acquire(i32 noundef %6), !dbg !244
  %7 = load i32, ptr %3, align 4, !dbg !245
  call void @reader_cs(i32 noundef %7), !dbg !246
  %8 = load i32, ptr %3, align 4, !dbg !247
  call void @reader_release(i32 noundef %8), !dbg !248
  ret ptr null, !dbg !249
}

declare i32 @pthread_join(i32 noundef, ptr noundef) #3

; Function Attrs: noinline nounwind optnone
define dso_local void @writer_acquire(i32 noundef %0) #0 !dbg !250 {
  %2 = alloca i32, align 4
  store i32 %0, ptr %2, align 4
    #dbg_declare(ptr %2, !251, !DIExpression(), !252)
  br label %3, !dbg !253

3:                                                ; preds = %1
  br label %4, !dbg !254

4:                                                ; preds = %3
  %5 = load i32, ptr %2, align 4, !dbg !256
  br label %6, !dbg !256

6:                                                ; preds = %4
  br label %7, !dbg !258

7:                                                ; preds = %6
  br label %8, !dbg !256

8:                                                ; preds = %7
  br label %9, !dbg !254

9:                                                ; preds = %8
  call void @rwlock_write_acquire(ptr noundef @lock), !dbg !260
  ret void, !dbg !261
}

; Function Attrs: noinline nounwind optnone
define internal void @rwlock_write_acquire(ptr noundef %0) #0 !dbg !262 {
  %2 = alloca ptr, align 4
  store ptr %0, ptr %2, align 4
    #dbg_declare(ptr %2, !266, !DIExpression(), !267)
  %3 = load ptr, ptr %2, align 4, !dbg !268
  %4 = getelementptr inbounds %struct.rwlock_s, ptr %3, i32 0, i32 1, !dbg !269
  %5 = call i32 @vatomic32_await_eq_set_rlx(ptr noundef %4, i32 noundef 0, i32 noundef 1), !dbg !270
  %6 = load ptr, ptr %2, align 4, !dbg !271
  %7 = getelementptr inbounds %struct.rwlock_s, ptr %6, i32 0, i32 2, !dbg !272
  %8 = load ptr, ptr %2, align 4, !dbg !273
  %9 = getelementptr inbounds %struct.rwlock_s, ptr %8, i32 0, i32 0, !dbg !274
  %10 = load i32, ptr %9, align 4, !dbg !274
  call void @semaphore_acquire(ptr noundef %7, i32 noundef %10), !dbg !275
  ret void, !dbg !276
}

; Function Attrs: noinline nounwind optnone
define dso_local void @writer_release(i32 noundef %0) #0 !dbg !277 {
  %2 = alloca i32, align 4
  store i32 %0, ptr %2, align 4
    #dbg_declare(ptr %2, !278, !DIExpression(), !279)
  br label %3, !dbg !280

3:                                                ; preds = %1
  br label %4, !dbg !281

4:                                                ; preds = %3
  %5 = load i32, ptr %2, align 4, !dbg !283
  br label %6, !dbg !283

6:                                                ; preds = %4
  br label %7, !dbg !285

7:                                                ; preds = %6
  br label %8, !dbg !283

8:                                                ; preds = %7
  br label %9, !dbg !281

9:                                                ; preds = %8
  call void @rwlock_write_release(ptr noundef @lock), !dbg !287
  ret void, !dbg !288
}

; Function Attrs: noinline nounwind optnone
define internal void @rwlock_write_release(ptr noundef %0) #0 !dbg !289 {
  %2 = alloca ptr, align 4
  store ptr %0, ptr %2, align 4
    #dbg_declare(ptr %2, !290, !DIExpression(), !291)
  %3 = load ptr, ptr %2, align 4, !dbg !292
  %4 = getelementptr inbounds %struct.rwlock_s, ptr %3, i32 0, i32 1, !dbg !293
  call void @vatomic32_write_rlx(ptr noundef %4, i32 noundef 0), !dbg !294
  %5 = load ptr, ptr %2, align 4, !dbg !295
  %6 = getelementptr inbounds %struct.rwlock_s, ptr %5, i32 0, i32 2, !dbg !296
  %7 = load ptr, ptr %2, align 4, !dbg !297
  %8 = getelementptr inbounds %struct.rwlock_s, ptr %7, i32 0, i32 0, !dbg !298
  %9 = load i32, ptr %8, align 4, !dbg !298
  call void @semaphore_release(ptr noundef %6, i32 noundef %9), !dbg !299
  ret void, !dbg !300
}

; Function Attrs: noinline nounwind optnone
define dso_local void @reader_acquire(i32 noundef %0) #0 !dbg !301 {
  %2 = alloca i32, align 4
  store i32 %0, ptr %2, align 4
    #dbg_declare(ptr %2, !302, !DIExpression(), !303)
  br label %3, !dbg !304

3:                                                ; preds = %1
  br label %4, !dbg !305

4:                                                ; preds = %3
  %5 = load i32, ptr %2, align 4, !dbg !307
  br label %6, !dbg !307

6:                                                ; preds = %4
  br label %7, !dbg !309

7:                                                ; preds = %6
  br label %8, !dbg !307

8:                                                ; preds = %7
  br label %9, !dbg !305

9:                                                ; preds = %8
  call void @rwlock_read_acquire(ptr noundef @lock), !dbg !311
  ret void, !dbg !312
}

; Function Attrs: noinline nounwind optnone
define internal void @rwlock_read_acquire(ptr noundef %0) #0 !dbg !313 {
  %2 = alloca ptr, align 4
  store ptr %0, ptr %2, align 4
    #dbg_declare(ptr %2, !314, !DIExpression(), !315)
  %3 = load ptr, ptr %2, align 4, !dbg !316
  %4 = getelementptr inbounds %struct.rwlock_s, ptr %3, i32 0, i32 1, !dbg !317
  %5 = call i32 @vatomic32_await_eq_rlx(ptr noundef %4, i32 noundef 0), !dbg !318
  %6 = load ptr, ptr %2, align 4, !dbg !319
  %7 = getelementptr inbounds %struct.rwlock_s, ptr %6, i32 0, i32 2, !dbg !320
  call void @semaphore_acquire(ptr noundef %7, i32 noundef 1), !dbg !321
  ret void, !dbg !322
}

; Function Attrs: noinline nounwind optnone
define dso_local void @reader_release(i32 noundef %0) #0 !dbg !323 {
  %2 = alloca i32, align 4
  store i32 %0, ptr %2, align 4
    #dbg_declare(ptr %2, !324, !DIExpression(), !325)
  br label %3, !dbg !326

3:                                                ; preds = %1
  br label %4, !dbg !327

4:                                                ; preds = %3
  %5 = load i32, ptr %2, align 4, !dbg !329
  br label %6, !dbg !329

6:                                                ; preds = %4
  br label %7, !dbg !331

7:                                                ; preds = %6
  br label %8, !dbg !329

8:                                                ; preds = %7
  br label %9, !dbg !327

9:                                                ; preds = %8
  call void @rwlock_read_release(ptr noundef @lock), !dbg !333
  ret void, !dbg !334
}

; Function Attrs: noinline nounwind optnone
define internal void @rwlock_read_release(ptr noundef %0) #0 !dbg !335 {
  %2 = alloca ptr, align 4
  store ptr %0, ptr %2, align 4
    #dbg_declare(ptr %2, !336, !DIExpression(), !337)
  %3 = load ptr, ptr %2, align 4, !dbg !338
  %4 = getelementptr inbounds %struct.rwlock_s, ptr %3, i32 0, i32 2, !dbg !339
  call void @semaphore_release(ptr noundef %4, i32 noundef 1), !dbg !340
  ret void, !dbg !341
}

declare void @__VERIFIER_loop_bound(i32 noundef) #3

; Function Attrs: noinline nounwind optnone
define internal i32 @vatomic32_await_eq_set_rlx(ptr noundef %0, i32 noundef %1, i32 noundef %2) #0 !dbg !342 {
  %4 = alloca ptr, align 4
  %5 = alloca i32, align 4
  %6 = alloca i32, align 4
  store ptr %0, ptr %4, align 4
    #dbg_declare(ptr %4, !347, !DIExpression(), !348)
  store i32 %1, ptr %5, align 4
    #dbg_declare(ptr %5, !349, !DIExpression(), !350)
  store i32 %2, ptr %6, align 4
    #dbg_declare(ptr %6, !351, !DIExpression(), !352)
  br label %7, !dbg !353

7:                                                ; preds = %11, %3
  %8 = load ptr, ptr %4, align 4, !dbg !354
  %9 = load i32, ptr %5, align 4, !dbg !356
  %10 = call i32 @vatomic32_await_eq_rlx(ptr noundef %8, i32 noundef %9), !dbg !357
  br label %11, !dbg !358

11:                                               ; preds = %7
  %12 = load ptr, ptr %4, align 4, !dbg !359
  %13 = load i32, ptr %5, align 4, !dbg !360
  %14 = load i32, ptr %6, align 4, !dbg !361
  %15 = call i32 @vatomic32_cmpxchg_rlx(ptr noundef %12, i32 noundef %13, i32 noundef %14), !dbg !362
  %16 = load i32, ptr %5, align 4, !dbg !363
  %17 = icmp ne i32 %15, %16, !dbg !364
  br i1 %17, label %7, label %18, !dbg !358, !llvm.loop !365

18:                                               ; preds = %11
  %19 = load i32, ptr %5, align 4, !dbg !367
  ret i32 %19, !dbg !368
}

; Function Attrs: noinline nounwind optnone
define internal void @semaphore_acquire(ptr noundef %0, i32 noundef %1) #0 !dbg !369 {
  %3 = alloca ptr, align 4
  %4 = alloca i32, align 4
  store ptr %0, ptr %3, align 4
    #dbg_declare(ptr %3, !373, !DIExpression(), !374)
  store i32 %1, ptr %4, align 4
    #dbg_declare(ptr %4, !375, !DIExpression(), !376)
  %5 = load ptr, ptr %3, align 4, !dbg !377
  %6 = getelementptr inbounds %struct.semaphore_s, ptr %5, i32 0, i32 0, !dbg !378
  %7 = load i32, ptr %4, align 4, !dbg !379
  %8 = load i32, ptr %4, align 4, !dbg !380
  %9 = call i32 @vatomic32_await_ge_sub_acq(ptr noundef %6, i32 noundef %7, i32 noundef %8), !dbg !381
  ret void, !dbg !382
}

; Function Attrs: noinline nounwind optnone
define internal i32 @vatomic32_await_eq_rlx(ptr noundef %0, i32 noundef %1) #0 !dbg !383 {
  %3 = alloca ptr, align 4
  %4 = alloca i32, align 4
  %5 = alloca i32, align 4
  %6 = alloca i32, align 4
  store ptr %0, ptr %3, align 4
    #dbg_declare(ptr %3, !386, !DIExpression(), !387)
  store i32 %1, ptr %4, align 4
    #dbg_declare(ptr %4, !388, !DIExpression(), !389)
    #dbg_declare(ptr %5, !390, !DIExpression(), !391)
  %7 = load i32, ptr %4, align 4, !dbg !392
  store i32 %7, ptr %5, align 4, !dbg !391
    #dbg_declare(ptr %6, !393, !DIExpression(), !394)
  store i32 0, ptr %6, align 4, !dbg !394
  call void @verification_loop_begin(), !dbg !395
  br label %8, !dbg !395

8:                                                ; preds = %22, %2
  call void @verification_spin_start(), !dbg !397
  %9 = load ptr, ptr %3, align 4, !dbg !397
  %10 = call i32 @vatomic32_read_rlx(ptr noundef %9), !dbg !397
  store i32 %10, ptr %6, align 4, !dbg !397
  %11 = load i32, ptr %4, align 4, !dbg !397
  %12 = icmp ne i32 %10, %11, !dbg !397
  br i1 %12, label %13, label %14, !dbg !397

13:                                               ; preds = %8
  br label %15, !dbg !397

14:                                               ; preds = %8
  call void @verification_spin_end(i32 noundef 1), !dbg !397
  br label %15, !dbg !397

15:                                               ; preds = %14, %13
  %16 = phi i32 [ 1, %13 ], [ 0, %14 ], !dbg !397
  %17 = icmp ne i32 %16, 0, !dbg !395
  br i1 %17, label %18, label %23, !dbg !395

18:                                               ; preds = %15
  br label %19, !dbg !399

19:                                               ; preds = %18
  br label %20, !dbg !401

20:                                               ; preds = %19
  %21 = load i32, ptr %6, align 4, !dbg !403
  store i32 %21, ptr %5, align 4, !dbg !404
  br label %22, !dbg !405

22:                                               ; preds = %20
  call void @verification_spin_end(i32 noundef 0), !dbg !397
  br label %8, !dbg !397, !llvm.loop !406

23:                                               ; preds = %15
  %24 = load i32, ptr %5, align 4, !dbg !408
  ret i32 %24, !dbg !409
}

; Function Attrs: noinline nounwind optnone
define internal i32 @vatomic32_cmpxchg_rlx(ptr noundef %0, i32 noundef %1, i32 noundef %2) #0 !dbg !410 {
  %4 = alloca ptr, align 4
  %5 = alloca i32, align 4
  %6 = alloca i32, align 4
  %7 = alloca i32, align 4
  %8 = alloca i32, align 4
  %9 = alloca i8, align 1
  store ptr %0, ptr %4, align 4
    #dbg_declare(ptr %4, !412, !DIExpression(), !413)
  store i32 %1, ptr %5, align 4
    #dbg_declare(ptr %5, !414, !DIExpression(), !415)
  store i32 %2, ptr %6, align 4
    #dbg_declare(ptr %6, !416, !DIExpression(), !417)
    #dbg_declare(ptr %7, !418, !DIExpression(), !419)
  %10 = load i32, ptr %5, align 4, !dbg !420
  store i32 %10, ptr %7, align 4, !dbg !419
  call void asm sideeffect "", "~{memory}"() #5, !dbg !421, !srcloc !422
  %11 = load ptr, ptr %4, align 4, !dbg !423
  %12 = getelementptr inbounds %struct.vatomic32_s, ptr %11, i32 0, i32 0, !dbg !424
  %13 = load i32, ptr %6, align 4, !dbg !425
  store i32 %13, ptr %8, align 4, !dbg !426
  %14 = load i32, ptr %7, align 4, !dbg !426
  %15 = load i32, ptr %8, align 4, !dbg !426
  %16 = cmpxchg ptr %12, i32 %14, i32 %15 monotonic monotonic, align 4, !dbg !426
  %17 = extractvalue { i32, i1 } %16, 0, !dbg !426
  %18 = extractvalue { i32, i1 } %16, 1, !dbg !426
  br i1 %18, label %20, label %19, !dbg !426

19:                                               ; preds = %3
  store i32 %17, ptr %7, align 4, !dbg !426
  br label %20, !dbg !426

20:                                               ; preds = %19, %3
  %21 = zext i1 %18 to i8, !dbg !426
  store i8 %21, ptr %9, align 1, !dbg !426
  %22 = load i8, ptr %9, align 1, !dbg !426
  %23 = trunc i8 %22 to i1, !dbg !426
  call void asm sideeffect "", "~{memory}"() #5, !dbg !427, !srcloc !428
  %24 = load i32, ptr %7, align 4, !dbg !429
  ret i32 %24, !dbg !430
}

; Function Attrs: noinline nounwind optnone
define internal void @verification_loop_begin() #0 !dbg !431 {
  ret void, !dbg !432
}

; Function Attrs: noinline nounwind optnone
define internal void @verification_spin_start() #0 !dbg !433 {
  ret void, !dbg !434
}

; Function Attrs: noinline nounwind optnone
define internal i32 @vatomic32_read_rlx(ptr noundef %0) #0 !dbg !435 {
  %2 = alloca ptr, align 4
  %3 = alloca i32, align 4
  %4 = alloca i32, align 4
  store ptr %0, ptr %2, align 4
    #dbg_declare(ptr %2, !438, !DIExpression(), !439)
  call void asm sideeffect "", "~{memory}"() #5, !dbg !440, !srcloc !441
    #dbg_declare(ptr %3, !442, !DIExpression(), !443)
  %5 = load ptr, ptr %2, align 4, !dbg !444
  %6 = getelementptr inbounds %struct.vatomic32_s, ptr %5, i32 0, i32 0, !dbg !445
  %7 = load atomic i32, ptr %6 monotonic, align 4, !dbg !446
  store i32 %7, ptr %4, align 4, !dbg !446
  %8 = load i32, ptr %4, align 4, !dbg !446
  store i32 %8, ptr %3, align 4, !dbg !443
  call void asm sideeffect "", "~{memory}"() #5, !dbg !447, !srcloc !448
  %9 = load i32, ptr %3, align 4, !dbg !449
  ret i32 %9, !dbg !450
}

; Function Attrs: noinline nounwind optnone
define internal void @verification_spin_end(i32 noundef %0) #0 !dbg !451 {
  %2 = alloca i32, align 4
  store i32 %0, ptr %2, align 4
    #dbg_declare(ptr %2, !454, !DIExpression(), !455)
  ret void, !dbg !456
}

; Function Attrs: noinline nounwind optnone
define internal i32 @vatomic32_await_ge_sub_acq(ptr noundef %0, i32 noundef %1, i32 noundef %2) #0 !dbg !457 {
  %4 = alloca ptr, align 4
  %5 = alloca i32, align 4
  %6 = alloca i32, align 4
  %7 = alloca i32, align 4
  %8 = alloca i32, align 4
  store ptr %0, ptr %4, align 4
    #dbg_declare(ptr %4, !458, !DIExpression(), !459)
  store i32 %1, ptr %5, align 4
    #dbg_declare(ptr %5, !460, !DIExpression(), !461)
  store i32 %2, ptr %6, align 4
    #dbg_declare(ptr %6, !462, !DIExpression(), !463)
    #dbg_declare(ptr %7, !464, !DIExpression(), !465)
  store i32 0, ptr %7, align 4, !dbg !465
    #dbg_declare(ptr %8, !466, !DIExpression(), !467)
  %9 = load ptr, ptr %4, align 4, !dbg !468
  %10 = call i32 @vatomic32_read_rlx(ptr noundef %9), !dbg !469
  store i32 %10, ptr %8, align 4, !dbg !467
  br label %11, !dbg !470

11:                                               ; preds = %23, %3
  %12 = load i32, ptr %8, align 4, !dbg !471
  store i32 %12, ptr %7, align 4, !dbg !473
  br label %13, !dbg !474

13:                                               ; preds = %18, %11
  %14 = load i32, ptr %7, align 4, !dbg !475
  %15 = load i32, ptr %5, align 4, !dbg !476
  %16 = icmp uge i32 %14, %15, !dbg !477
  %17 = xor i1 %16, true, !dbg !478
  br i1 %17, label %18, label %22, !dbg !474

18:                                               ; preds = %13
  %19 = load ptr, ptr %4, align 4, !dbg !479
  %20 = load i32, ptr %7, align 4, !dbg !481
  %21 = call i32 @vatomic32_await_neq_rlx(ptr noundef %19, i32 noundef %20), !dbg !482
  store i32 %21, ptr %7, align 4, !dbg !483
  br label %13, !dbg !474, !llvm.loop !484

22:                                               ; preds = %13
  br label %23, !dbg !486

23:                                               ; preds = %22
  %24 = load ptr, ptr %4, align 4, !dbg !487
  %25 = load i32, ptr %7, align 4, !dbg !488
  %26 = load i32, ptr %7, align 4, !dbg !489
  %27 = load i32, ptr %6, align 4, !dbg !490
  %28 = sub i32 %26, %27, !dbg !491
  %29 = call i32 @vatomic32_cmpxchg_acq(ptr noundef %24, i32 noundef %25, i32 noundef %28), !dbg !492
  store i32 %29, ptr %8, align 4, !dbg !493
  %30 = load i32, ptr %7, align 4, !dbg !494
  %31 = icmp ne i32 %29, %30, !dbg !495
  br i1 %31, label %11, label %32, !dbg !486, !llvm.loop !496

32:                                               ; preds = %23
  %33 = load i32, ptr %8, align 4, !dbg !498
  ret i32 %33, !dbg !499
}

; Function Attrs: noinline nounwind optnone
define internal i32 @vatomic32_await_neq_rlx(ptr noundef %0, i32 noundef %1) #0 !dbg !500 {
  %3 = alloca ptr, align 4
  %4 = alloca i32, align 4
  %5 = alloca i32, align 4
  store ptr %0, ptr %3, align 4
    #dbg_declare(ptr %3, !501, !DIExpression(), !502)
  store i32 %1, ptr %4, align 4
    #dbg_declare(ptr %4, !503, !DIExpression(), !504)
    #dbg_declare(ptr %5, !505, !DIExpression(), !506)
  store i32 0, ptr %5, align 4, !dbg !506
  call void @verification_loop_begin(), !dbg !507
  br label %6, !dbg !507

6:                                                ; preds = %20, %2
  call void @verification_spin_start(), !dbg !509
  %7 = load ptr, ptr %3, align 4, !dbg !509
  %8 = call i32 @vatomic32_read_rlx(ptr noundef %7), !dbg !509
  store i32 %8, ptr %5, align 4, !dbg !509
  %9 = load i32, ptr %5, align 4, !dbg !509
  %10 = load i32, ptr %4, align 4, !dbg !509
  %11 = icmp eq i32 %9, %10, !dbg !509
  br i1 %11, label %12, label %13, !dbg !509

12:                                               ; preds = %6
  br label %14, !dbg !509

13:                                               ; preds = %6
  call void @verification_spin_end(i32 noundef 1), !dbg !509
  br label %14, !dbg !509

14:                                               ; preds = %13, %12
  %15 = phi i32 [ 1, %12 ], [ 0, %13 ], !dbg !509
  %16 = icmp ne i32 %15, 0, !dbg !507
  br i1 %16, label %17, label %21, !dbg !507

17:                                               ; preds = %14
  br label %18, !dbg !511

18:                                               ; preds = %17
  br label %19, !dbg !513

19:                                               ; preds = %18
  br label %20, !dbg !515

20:                                               ; preds = %19
  call void @verification_spin_end(i32 noundef 0), !dbg !509
  br label %6, !dbg !509, !llvm.loop !516

21:                                               ; preds = %14
  %22 = load i32, ptr %5, align 4, !dbg !518
  ret i32 %22, !dbg !519
}

; Function Attrs: noinline nounwind optnone
define internal i32 @vatomic32_cmpxchg_acq(ptr noundef %0, i32 noundef %1, i32 noundef %2) #0 !dbg !520 {
  %4 = alloca ptr, align 4
  %5 = alloca i32, align 4
  %6 = alloca i32, align 4
  %7 = alloca i32, align 4
  %8 = alloca i32, align 4
  %9 = alloca i8, align 1
  store ptr %0, ptr %4, align 4
    #dbg_declare(ptr %4, !521, !DIExpression(), !522)
  store i32 %1, ptr %5, align 4
    #dbg_declare(ptr %5, !523, !DIExpression(), !524)
  store i32 %2, ptr %6, align 4
    #dbg_declare(ptr %6, !525, !DIExpression(), !526)
    #dbg_declare(ptr %7, !527, !DIExpression(), !528)
  %10 = load i32, ptr %5, align 4, !dbg !529
  store i32 %10, ptr %7, align 4, !dbg !528
  call void asm sideeffect "", "~{memory}"() #5, !dbg !530, !srcloc !531
  %11 = load ptr, ptr %4, align 4, !dbg !532
  %12 = getelementptr inbounds %struct.vatomic32_s, ptr %11, i32 0, i32 0, !dbg !533
  %13 = load i32, ptr %6, align 4, !dbg !534
  store i32 %13, ptr %8, align 4, !dbg !535
  %14 = load i32, ptr %7, align 4, !dbg !535
  %15 = load i32, ptr %8, align 4, !dbg !535
  %16 = cmpxchg ptr %12, i32 %14, i32 %15 acquire acquire, align 4, !dbg !535
  %17 = extractvalue { i32, i1 } %16, 0, !dbg !535
  %18 = extractvalue { i32, i1 } %16, 1, !dbg !535
  br i1 %18, label %20, label %19, !dbg !535

19:                                               ; preds = %3
  store i32 %17, ptr %7, align 4, !dbg !535
  br label %20, !dbg !535

20:                                               ; preds = %19, %3
  %21 = zext i1 %18 to i8, !dbg !535
  store i8 %21, ptr %9, align 1, !dbg !535
  %22 = load i8, ptr %9, align 1, !dbg !535
  %23 = trunc i8 %22 to i1, !dbg !535
  call void asm sideeffect "", "~{memory}"() #5, !dbg !536, !srcloc !537
  %24 = load i32, ptr %7, align 4, !dbg !538
  ret i32 %24, !dbg !539
}

; Function Attrs: noinline nounwind optnone
define internal void @vatomic32_write_rlx(ptr noundef %0, i32 noundef %1) #0 !dbg !540 {
  %3 = alloca ptr, align 4
  %4 = alloca i32, align 4
  %5 = alloca i32, align 4
  store ptr %0, ptr %3, align 4
    #dbg_declare(ptr %3, !543, !DIExpression(), !544)
  store i32 %1, ptr %4, align 4
    #dbg_declare(ptr %4, !545, !DIExpression(), !546)
  call void asm sideeffect "", "~{memory}"() #5, !dbg !547, !srcloc !548
  %6 = load ptr, ptr %3, align 4, !dbg !549
  %7 = getelementptr inbounds %struct.vatomic32_s, ptr %6, i32 0, i32 0, !dbg !550
  %8 = load i32, ptr %4, align 4, !dbg !551
  store i32 %8, ptr %5, align 4, !dbg !552
  %9 = load i32, ptr %5, align 4, !dbg !552
  store atomic i32 %9, ptr %7 monotonic, align 4, !dbg !552
  call void asm sideeffect "", "~{memory}"() #5, !dbg !553, !srcloc !554
  ret void, !dbg !555
}

; Function Attrs: noinline nounwind optnone
define internal void @semaphore_release(ptr noundef %0, i32 noundef %1) #0 !dbg !556 {
  %3 = alloca ptr, align 4
  %4 = alloca i32, align 4
  store ptr %0, ptr %3, align 4
    #dbg_declare(ptr %3, !557, !DIExpression(), !558)
  store i32 %1, ptr %4, align 4
    #dbg_declare(ptr %4, !559, !DIExpression(), !560)
  %5 = load ptr, ptr %3, align 4, !dbg !561
  %6 = getelementptr inbounds %struct.semaphore_s, ptr %5, i32 0, i32 0, !dbg !562
  %7 = load i32, ptr %4, align 4, !dbg !563
  call void @vatomic32_add_rel(ptr noundef %6, i32 noundef %7), !dbg !564
  ret void, !dbg !565
}

; Function Attrs: noinline nounwind optnone
define internal void @vatomic32_add_rel(ptr noundef %0, i32 noundef %1) #0 !dbg !566 {
  %3 = alloca ptr, align 4
  %4 = alloca i32, align 4
  store ptr %0, ptr %3, align 4
    #dbg_declare(ptr %3, !567, !DIExpression(), !568)
  store i32 %1, ptr %4, align 4
    #dbg_declare(ptr %4, !569, !DIExpression(), !570)
  %5 = load ptr, ptr %3, align 4, !dbg !571
  %6 = load i32, ptr %4, align 4, !dbg !572
  %7 = call i32 @vatomic32_get_add_rel(ptr noundef %5, i32 noundef %6), !dbg !573
  ret void, !dbg !574
}

; Function Attrs: noinline nounwind optnone
define internal i32 @vatomic32_get_add_rel(ptr noundef %0, i32 noundef %1) #0 !dbg !575 {
  %3 = alloca ptr, align 4
  %4 = alloca i32, align 4
  %5 = alloca i32, align 4
  %6 = alloca i32, align 4
  %7 = alloca i32, align 4
  store ptr %0, ptr %3, align 4
    #dbg_declare(ptr %3, !576, !DIExpression(), !577)
  store i32 %1, ptr %4, align 4
    #dbg_declare(ptr %4, !578, !DIExpression(), !579)
  call void asm sideeffect "", "~{memory}"() #5, !dbg !580, !srcloc !581
    #dbg_declare(ptr %5, !582, !DIExpression(), !583)
  %8 = load ptr, ptr %3, align 4, !dbg !584
  %9 = getelementptr inbounds %struct.vatomic32_s, ptr %8, i32 0, i32 0, !dbg !585
  %10 = load i32, ptr %4, align 4, !dbg !586
  store i32 %10, ptr %6, align 4, !dbg !587
  %11 = load i32, ptr %6, align 4, !dbg !587
  %12 = atomicrmw add ptr %9, i32 %11 release, align 4, !dbg !587
  store i32 %12, ptr %7, align 4, !dbg !587
  %13 = load i32, ptr %7, align 4, !dbg !587
  store i32 %13, ptr %5, align 4, !dbg !583
  call void asm sideeffect "", "~{memory}"() #5, !dbg !588, !srcloc !589
  %14 = load i32, ptr %5, align 4, !dbg !590
  ret i32 %14, !dbg !591
}

attributes #0 = { noinline nounwind optnone "frame-pointer"="all" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="generic" "target-features"="+armv7-a,+dsp,+fp64,+vfp2,+vfp2sp,+vfp3d16,+vfp3d16sp,-aes,-d32,-fp-armv8,-fp-armv8d16,-fp-armv8d16sp,-fp-armv8sp,-fp16,-fp16fml,-fullfp16,-neon,-sha2,-thumb-mode,-vfp3,-vfp3sp,-vfp4,-vfp4d16,-vfp4d16sp,-vfp4sp" }
attributes #1 = { cold noreturn nounwind "frame-pointer"="all" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="generic" "target-features"="+armv7-a,+dsp,+fp64,+vfp2,+vfp2sp,+vfp3d16,+vfp3d16sp,-aes,-d32,-fp-armv8,-fp-armv8d16,-fp-armv8d16sp,-fp-armv8sp,-fp16,-fp16fml,-fullfp16,-neon,-sha2,-thumb-mode,-vfp3,-vfp3sp,-vfp4,-vfp4d16,-vfp4d16sp,-vfp4sp" }
attributes #2 = { nounwind "frame-pointer"="all" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="generic" "target-features"="+armv7-a,+dsp,+fp64,+vfp2,+vfp2sp,+vfp3d16,+vfp3d16sp,-aes,-d32,-fp-armv8,-fp-armv8d16,-fp-armv8d16sp,-fp-armv8sp,-fp16,-fp16fml,-fullfp16,-neon,-sha2,-thumb-mode,-vfp3,-vfp3sp,-vfp4,-vfp4d16,-vfp4d16sp,-vfp4sp" }
attributes #3 = { "frame-pointer"="all" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="generic" "target-features"="+armv7-a,+dsp,+fp64,+vfp2,+vfp2sp,+vfp3d16,+vfp3d16sp,-aes,-d32,-fp-armv8,-fp-armv8d16,-fp-armv8d16sp,-fp-armv8sp,-fp16,-fp16fml,-fullfp16,-neon,-sha2,-thumb-mode,-vfp3,-vfp3sp,-vfp4,-vfp4d16,-vfp4d16sp,-vfp4sp" }
attributes #4 = { cold noreturn nounwind }
attributes #5 = { nounwind }

!llvm.dbg.cu = !{!2}
!llvm.module.flags = !{!75, !76, !77, !78, !79, !80, !81}
!llvm.ident = !{!82}

!0 = !DIGlobalVariableExpression(var: !1, expr: !DIExpression())
!1 = distinct !DIGlobalVariable(name: "g_cs_x", scope: !2, file: !19, line: 107, type: !6, isLocal: true, isDefinition: true)
!2 = distinct !DICompileUnit(language: DW_LANG_C11, file: !3, producer: "Debian clang version 19.1.7 (3+b1)", isOptimized: false, runtimeVersion: 0, emissionKind: FullDebug, retainedTypes: !4, globals: !16, splitDebugInlining: false, nameTableKind: None)
!3 = !DIFile(filename: "/opt/libvsync/test/spinlock/rwlock.c", directory: "/opt/dat3m", checksumkind: CSK_MD5, checksum: "72c8436f6098af874bd860f9e051416c")
!4 = !{!5, !6, !13}
!5 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: null, size: 32)
!6 = !DIDerivedType(tag: DW_TAG_typedef, name: "vuint32_t", file: !7, line: 35, baseType: !8)
!7 = !DIFile(filename: "libvsync/include/vsync/vtypes.h", directory: "/opt", checksumkind: CSK_MD5, checksum: "aaa1f2b109e421984c5d277d9f20f032")
!8 = !DIDerivedType(tag: DW_TAG_typedef, name: "uint32_t", file: !9, line: 26, baseType: !10)
!9 = !DIFile(filename: "/usr/arm-linux-gnueabihf/include/bits/stdint-uintn.h", directory: "", checksumkind: CSK_MD5, checksum: "006a4d9ce94ea5734db820ef3fdd4790")
!10 = !DIDerivedType(tag: DW_TAG_typedef, name: "__uint32_t", file: !11, line: 42, baseType: !12)
!11 = !DIFile(filename: "/usr/arm-linux-gnueabihf/include/bits/types.h", directory: "", checksumkind: CSK_MD5, checksum: "0737a53e1b85eab0e0ba9675962d13f4")
!12 = !DIBasicType(name: "unsigned int", size: 32, encoding: DW_ATE_unsigned)
!13 = !DIDerivedType(tag: DW_TAG_typedef, name: "vuintptr_t", file: !7, line: 37, baseType: !14)
!14 = !DIDerivedType(tag: DW_TAG_typedef, name: "uintptr_t", file: !15, line: 85, baseType: !12)
!15 = !DIFile(filename: "/usr/arm-linux-gnueabihf/include/stdint.h", directory: "", checksumkind: CSK_MD5, checksum: "a010b332c1b55b6d664dc31f0502baaf")
!16 = !{!17, !24, !29, !34, !40, !45, !48, !53, !0, !73}
!17 = !DIGlobalVariableExpression(var: !18, expr: !DIExpression())
!18 = distinct !DIGlobalVariable(scope: null, file: !19, line: 122, type: !20, isLocal: true, isDefinition: true)
!19 = !DIFile(filename: "libvsync/include/test/boilerplate/reader_writer.h", directory: "/opt", checksumkind: CSK_MD5, checksum: "d7d8f55e1b64cc4a2490f8e77d8a3c50")
!20 = !DICompositeType(tag: DW_TAG_array_type, baseType: !21, size: 200, elements: !22)
!21 = !DIBasicType(name: "char", size: 8, encoding: DW_ATE_unsigned_char)
!22 = !{!23}
!23 = !DISubrange(count: 25)
!24 = !DIGlobalVariableExpression(var: !25, expr: !DIExpression())
!25 = distinct !DIGlobalVariable(scope: null, file: !19, line: 122, type: !26, isLocal: true, isDefinition: true)
!26 = !DICompositeType(tag: DW_TAG_array_type, baseType: !21, size: 256, elements: !27)
!27 = !{!28}
!28 = !DISubrange(count: 32)
!29 = !DIGlobalVariableExpression(var: !30, expr: !DIExpression())
!30 = distinct !DIGlobalVariable(scope: null, file: !19, line: 122, type: !31, isLocal: true, isDefinition: true)
!31 = !DICompositeType(tag: DW_TAG_array_type, baseType: !21, size: 440, elements: !32)
!32 = !{!33}
!33 = !DISubrange(count: 55)
!34 = !DIGlobalVariableExpression(var: !35, expr: !DIExpression())
!35 = distinct !DIGlobalVariable(scope: null, file: !19, line: 122, type: !36, isLocal: true, isDefinition: true)
!36 = !DICompositeType(tag: DW_TAG_array_type, baseType: !37, size: 208, elements: !38)
!37 = !DIDerivedType(tag: DW_TAG_const_type, baseType: !21)
!38 = !{!39}
!39 = !DISubrange(count: 26)
!40 = !DIGlobalVariableExpression(var: !41, expr: !DIExpression())
!41 = distinct !DIGlobalVariable(scope: null, file: !19, line: 127, type: !42, isLocal: true, isDefinition: true)
!42 = !DICompositeType(tag: DW_TAG_array_type, baseType: !21, size: 136, elements: !43)
!43 = !{!44}
!44 = !DISubrange(count: 17)
!45 = !DIGlobalVariableExpression(var: !46, expr: !DIExpression())
!46 = distinct !DIGlobalVariable(scope: null, file: !19, line: 127, type: !47, isLocal: true, isDefinition: true)
!47 = !DICompositeType(tag: DW_TAG_array_type, baseType: !37, size: 136, elements: !43)
!48 = !DIGlobalVariableExpression(var: !49, expr: !DIExpression())
!49 = distinct !DIGlobalVariable(scope: null, file: !19, line: 128, type: !50, isLocal: true, isDefinition: true)
!50 = !DICompositeType(tag: DW_TAG_array_type, baseType: !21, size: 96, elements: !51)
!51 = !{!52}
!52 = !DISubrange(count: 12)
!53 = !DIGlobalVariableExpression(var: !54, expr: !DIExpression())
!54 = distinct !DIGlobalVariable(name: "lock", scope: !2, file: !55, line: 17, type: !56, isLocal: false, isDefinition: true)
!55 = !DIFile(filename: "libvsync/test/spinlock/rwlock.c", directory: "/opt", checksumkind: CSK_MD5, checksum: "72c8436f6098af874bd860f9e051416c")
!56 = !DIDerivedType(tag: DW_TAG_typedef, name: "rwlock_t", file: !57, line: 55, baseType: !58)
!57 = !DIFile(filename: "libvsync/include/vsync/spinlock/rwlock.h", directory: "/opt", checksumkind: CSK_MD5, checksum: "da7cc8a3fa44a15d7deb7caf7af85b14")
!58 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "rwlock_s", file: !57, line: 51, size: 96, elements: !59)
!59 = !{!60, !61, !67}
!60 = !DIDerivedType(tag: DW_TAG_member, name: "n", scope: !58, file: !57, line: 52, baseType: !6, size: 32)
!61 = !DIDerivedType(tag: DW_TAG_member, name: "wb", scope: !58, file: !57, line: 53, baseType: !62, size: 32, align: 32, offset: 32)
!62 = !DIDerivedType(tag: DW_TAG_typedef, name: "vatomic32_t", file: !63, line: 35, baseType: !64)
!63 = !DIFile(filename: "libvsync/include/vsync/atomic/internal/types.h", directory: "/opt", checksumkind: CSK_MD5, checksum: "4649bfff29481cecec17d9044409fd19")
!64 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "vatomic32_s", file: !63, line: 33, size: 32, align: 32, elements: !65)
!65 = !{!66}
!66 = !DIDerivedType(tag: DW_TAG_member, name: "_v", scope: !64, file: !63, line: 34, baseType: !6, size: 32)
!67 = !DIDerivedType(tag: DW_TAG_member, name: "rs", scope: !58, file: !57, line: 54, baseType: !68, size: 32, offset: 64)
!68 = !DIDerivedType(tag: DW_TAG_typedef, name: "semaphore_t", file: !69, line: 23, baseType: !70)
!69 = !DIFile(filename: "libvsync/include/vsync/spinlock/semaphore.h", directory: "/opt", checksumkind: CSK_MD5, checksum: "bacec207ec49ce6e19e7aeaabf30f612")
!70 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "semaphore_s", file: !69, line: 21, size: 32, elements: !71)
!71 = !{!72}
!72 = !DIDerivedType(tag: DW_TAG_member, name: "s", scope: !70, file: !69, line: 22, baseType: !62, size: 32, align: 32)
!73 = !DIGlobalVariableExpression(var: !74, expr: !DIExpression())
!74 = distinct !DIGlobalVariable(name: "g_cs_y", scope: !2, file: !19, line: 108, type: !6, isLocal: true, isDefinition: true)
!75 = !{i32 7, !"Dwarf Version", i32 5}
!76 = !{i32 2, !"Debug Info Version", i32 3}
!77 = !{i32 1, !"wchar_size", i32 4}
!78 = !{i32 1, !"min_enum_size", i32 4}
!79 = !{i32 8, !"PIC Level", i32 2}
!80 = !{i32 7, !"PIE Level", i32 2}
!81 = !{i32 7, !"frame-pointer", i32 2}
!82 = !{!"Debian clang version 19.1.7 (3+b1)"}
!83 = distinct !DISubprogram(name: "init", scope: !19, file: !19, line: 51, type: !84, scopeLine: 52, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !2)
!84 = !DISubroutineType(types: !85)
!85 = !{null}
!86 = !DILocation(line: 53, column: 1, scope: !83)
!87 = distinct !DISubprogram(name: "post", scope: !19, file: !19, line: 60, type: !84, scopeLine: 61, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !2)
!88 = !DILocation(line: 62, column: 1, scope: !87)
!89 = distinct !DISubprogram(name: "fini", scope: !19, file: !19, line: 69, type: !84, scopeLine: 70, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !2)
!90 = !DILocation(line: 71, column: 1, scope: !89)
!91 = distinct !DISubprogram(name: "writer_cs", scope: !19, file: !19, line: 111, type: !92, scopeLine: 112, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !2, retainedNodes: !94)
!92 = !DISubroutineType(types: !93)
!93 = !{null, !6}
!94 = !{}
!95 = !DILocalVariable(name: "tid", arg: 1, scope: !91, file: !19, line: 111, type: !6)
!96 = !DILocation(line: 111, column: 21, scope: !91)
!97 = !DILocation(line: 113, column: 5, scope: !91)
!98 = !DILocation(line: 113, column: 5, scope: !99)
!99 = distinct !DILexicalBlock(scope: !91, file: !19, line: 113, column: 5)
!100 = !DILocation(line: 113, column: 5, scope: !101)
!101 = distinct !DILexicalBlock(scope: !99, file: !19, line: 113, column: 5)
!102 = !DILocation(line: 113, column: 5, scope: !103)
!103 = distinct !DILexicalBlock(scope: !101, file: !19, line: 113, column: 5)
!104 = !DILocation(line: 114, column: 11, scope: !91)
!105 = !DILocation(line: 115, column: 11, scope: !91)
!106 = !DILocation(line: 116, column: 1, scope: !91)
!107 = distinct !DISubprogram(name: "reader_cs", scope: !19, file: !19, line: 118, type: !92, scopeLine: 119, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !2, retainedNodes: !94)
!108 = !DILocalVariable(name: "tid", arg: 1, scope: !107, file: !19, line: 118, type: !6)
!109 = !DILocation(line: 118, column: 21, scope: !107)
!110 = !DILocation(line: 120, column: 5, scope: !107)
!111 = !DILocation(line: 120, column: 5, scope: !112)
!112 = distinct !DILexicalBlock(scope: !107, file: !19, line: 120, column: 5)
!113 = !DILocation(line: 120, column: 5, scope: !114)
!114 = distinct !DILexicalBlock(scope: !112, file: !19, line: 120, column: 5)
!115 = !DILocation(line: 120, column: 5, scope: !116)
!116 = distinct !DILexicalBlock(scope: !114, file: !19, line: 120, column: 5)
!117 = !DILocalVariable(name: "a", scope: !107, file: !19, line: 121, type: !12)
!118 = !DILocation(line: 121, column: 14, scope: !107)
!119 = !DILocation(line: 121, column: 19, scope: !107)
!120 = !DILocation(line: 121, column: 29, scope: !107)
!121 = !DILocation(line: 121, column: 26, scope: !107)
!122 = !DILocation(line: 122, column: 5, scope: !123)
!123 = distinct !DILexicalBlock(scope: !124, file: !19, line: 122, column: 5)
!124 = distinct !DILexicalBlock(scope: !107, file: !19, line: 122, column: 5)
!125 = !DILocation(line: 122, column: 5, scope: !124)
!126 = !DILocation(line: 123, column: 1, scope: !107)
!127 = distinct !DISubprogram(name: "check", scope: !19, file: !19, line: 125, type: !84, scopeLine: 126, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !2)
!128 = !DILocation(line: 127, column: 5, scope: !129)
!129 = distinct !DILexicalBlock(scope: !130, file: !19, line: 127, column: 5)
!130 = distinct !DILexicalBlock(scope: !127, file: !19, line: 127, column: 5)
!131 = !DILocation(line: 127, column: 5, scope: !130)
!132 = !DILocation(line: 128, column: 5, scope: !133)
!133 = distinct !DILexicalBlock(scope: !134, file: !19, line: 128, column: 5)
!134 = distinct !DILexicalBlock(scope: !127, file: !19, line: 128, column: 5)
!135 = !DILocation(line: 128, column: 5, scope: !134)
!136 = !DILocation(line: 129, column: 1, scope: !127)
!137 = distinct !DISubprogram(name: "main", scope: !19, file: !19, line: 155, type: !138, scopeLine: 156, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !2, retainedNodes: !94)
!138 = !DISubroutineType(types: !139)
!139 = !{!140}
!140 = !DIBasicType(name: "int", size: 32, encoding: DW_ATE_signed)
!141 = !DILocalVariable(name: "t", scope: !137, file: !19, line: 157, type: !142)
!142 = !DICompositeType(tag: DW_TAG_array_type, baseType: !143, size: 96, elements: !146)
!143 = !DIDerivedType(tag: DW_TAG_typedef, name: "pthread_t", file: !144, line: 27, baseType: !145)
!144 = !DIFile(filename: "/usr/arm-linux-gnueabihf/include/bits/pthreadtypes.h", directory: "", checksumkind: CSK_MD5, checksum: "8e06fe5d0f3f3d4ee6a7a8929dd2b809")
!145 = !DIBasicType(name: "unsigned long", size: 32, encoding: DW_ATE_unsigned)
!146 = !{!147}
!147 = !DISubrange(count: 3)
!148 = !DILocation(line: 157, column: 15, scope: !137)
!149 = !DILocation(line: 164, column: 5, scope: !137)
!150 = !DILocation(line: 166, column: 5, scope: !137)
!151 = !DILocalVariable(name: "i", scope: !152, file: !19, line: 167, type: !13)
!152 = distinct !DILexicalBlock(scope: !137, file: !19, line: 167, column: 5)
!153 = !DILocation(line: 167, column: 21, scope: !152)
!154 = !DILocation(line: 167, column: 10, scope: !152)
!155 = !DILocation(line: 167, column: 28, scope: !156)
!156 = distinct !DILexicalBlock(scope: !152, file: !19, line: 167, column: 5)
!157 = !DILocation(line: 167, column: 30, scope: !156)
!158 = !DILocation(line: 167, column: 5, scope: !152)
!159 = !DILocation(line: 168, column: 33, scope: !160)
!160 = distinct !DILexicalBlock(scope: !156, file: !19, line: 167, column: 47)
!161 = !DILocation(line: 168, column: 31, scope: !160)
!162 = !DILocation(line: 168, column: 56, scope: !160)
!163 = !DILocation(line: 168, column: 48, scope: !160)
!164 = !DILocation(line: 168, column: 15, scope: !160)
!165 = !DILocation(line: 169, column: 5, scope: !160)
!166 = !DILocation(line: 167, column: 43, scope: !156)
!167 = !DILocation(line: 167, column: 5, scope: !156)
!168 = distinct !{!168, !158, !169, !170}
!169 = !DILocation(line: 169, column: 5, scope: !152)
!170 = !{!"llvm.loop.mustprogress"}
!171 = !DILocation(line: 171, column: 5, scope: !137)
!172 = !DILocalVariable(name: "i", scope: !173, file: !19, line: 172, type: !13)
!173 = distinct !DILexicalBlock(scope: !137, file: !19, line: 172, column: 5)
!174 = !DILocation(line: 172, column: 21, scope: !173)
!175 = !DILocation(line: 172, column: 10, scope: !173)
!176 = !DILocation(line: 172, column: 35, scope: !177)
!177 = distinct !DILexicalBlock(scope: !173, file: !19, line: 172, column: 5)
!178 = !DILocation(line: 172, column: 37, scope: !177)
!179 = !DILocation(line: 172, column: 5, scope: !173)
!180 = !DILocation(line: 173, column: 33, scope: !181)
!181 = distinct !DILexicalBlock(scope: !177, file: !19, line: 172, column: 54)
!182 = !DILocation(line: 173, column: 31, scope: !181)
!183 = !DILocation(line: 173, column: 56, scope: !181)
!184 = !DILocation(line: 173, column: 48, scope: !181)
!185 = !DILocation(line: 173, column: 15, scope: !181)
!186 = !DILocation(line: 174, column: 5, scope: !181)
!187 = !DILocation(line: 172, column: 50, scope: !177)
!188 = !DILocation(line: 172, column: 5, scope: !177)
!189 = distinct !{!189, !179, !190, !170}
!190 = !DILocation(line: 174, column: 5, scope: !173)
!191 = !DILocation(line: 176, column: 5, scope: !137)
!192 = !DILocation(line: 178, column: 5, scope: !137)
!193 = !DILocalVariable(name: "i", scope: !194, file: !19, line: 179, type: !13)
!194 = distinct !DILexicalBlock(scope: !137, file: !19, line: 179, column: 5)
!195 = !DILocation(line: 179, column: 21, scope: !194)
!196 = !DILocation(line: 179, column: 10, scope: !194)
!197 = !DILocation(line: 179, column: 28, scope: !198)
!198 = distinct !DILexicalBlock(scope: !194, file: !19, line: 179, column: 5)
!199 = !DILocation(line: 179, column: 30, scope: !198)
!200 = !DILocation(line: 179, column: 5, scope: !194)
!201 = !DILocation(line: 180, column: 30, scope: !202)
!202 = distinct !DILexicalBlock(scope: !198, file: !19, line: 179, column: 47)
!203 = !DILocation(line: 180, column: 28, scope: !202)
!204 = !DILocation(line: 180, column: 15, scope: !202)
!205 = !DILocation(line: 181, column: 5, scope: !202)
!206 = !DILocation(line: 179, column: 43, scope: !198)
!207 = !DILocation(line: 179, column: 5, scope: !198)
!208 = distinct !{!208, !200, !209, !170}
!209 = !DILocation(line: 181, column: 5, scope: !194)
!210 = !DILocation(line: 188, column: 5, scope: !137)
!211 = !DILocation(line: 189, column: 5, scope: !137)
!212 = !DILocation(line: 191, column: 5, scope: !137)
!213 = distinct !DISubprogram(name: "verification_loop_bound", scope: !214, file: !214, line: 79, type: !92, scopeLine: 80, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2, retainedNodes: !94)
!214 = !DIFile(filename: "libvsync/include/vsync/common/verify.h", directory: "/opt", checksumkind: CSK_MD5, checksum: "692d84b0ec631f75349f61ab8937035c")
!215 = !DILocalVariable(name: "bound", arg: 1, scope: !213, file: !214, line: 79, type: !6)
!216 = !DILocation(line: 79, column: 35, scope: !213)
!217 = !DILocation(line: 81, column: 27, scope: !213)
!218 = !DILocation(line: 81, column: 5, scope: !213)
!219 = !DILocation(line: 82, column: 1, scope: !213)
!220 = distinct !DISubprogram(name: "writer", scope: !19, file: !19, line: 134, type: !221, scopeLine: 135, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2, retainedNodes: !94)
!221 = !DISubroutineType(types: !222)
!222 = !{!5, !5}
!223 = !DILocalVariable(name: "arg", arg: 1, scope: !220, file: !19, line: 134, type: !5)
!224 = !DILocation(line: 134, column: 14, scope: !220)
!225 = !DILocalVariable(name: "tid", scope: !220, file: !19, line: 136, type: !6)
!226 = !DILocation(line: 136, column: 15, scope: !220)
!227 = !DILocation(line: 136, column: 44, scope: !220)
!228 = !DILocation(line: 136, column: 32, scope: !220)
!229 = !DILocation(line: 137, column: 20, scope: !220)
!230 = !DILocation(line: 137, column: 5, scope: !220)
!231 = !DILocation(line: 138, column: 15, scope: !220)
!232 = !DILocation(line: 138, column: 5, scope: !220)
!233 = !DILocation(line: 139, column: 20, scope: !220)
!234 = !DILocation(line: 139, column: 5, scope: !220)
!235 = !DILocation(line: 140, column: 5, scope: !220)
!236 = distinct !DISubprogram(name: "reader", scope: !19, file: !19, line: 144, type: !221, scopeLine: 145, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2, retainedNodes: !94)
!237 = !DILocalVariable(name: "arg", arg: 1, scope: !236, file: !19, line: 144, type: !5)
!238 = !DILocation(line: 144, column: 14, scope: !236)
!239 = !DILocalVariable(name: "tid", scope: !236, file: !19, line: 146, type: !6)
!240 = !DILocation(line: 146, column: 15, scope: !236)
!241 = !DILocation(line: 146, column: 44, scope: !236)
!242 = !DILocation(line: 146, column: 32, scope: !236)
!243 = !DILocation(line: 147, column: 20, scope: !236)
!244 = !DILocation(line: 147, column: 5, scope: !236)
!245 = !DILocation(line: 148, column: 15, scope: !236)
!246 = !DILocation(line: 148, column: 5, scope: !236)
!247 = !DILocation(line: 149, column: 20, scope: !236)
!248 = !DILocation(line: 149, column: 5, scope: !236)
!249 = !DILocation(line: 151, column: 5, scope: !236)
!250 = distinct !DISubprogram(name: "writer_acquire", scope: !55, file: !55, line: 20, type: !92, scopeLine: 21, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !2, retainedNodes: !94)
!251 = !DILocalVariable(name: "tid", arg: 1, scope: !250, file: !55, line: 20, type: !6)
!252 = !DILocation(line: 20, column: 26, scope: !250)
!253 = !DILocation(line: 22, column: 5, scope: !250)
!254 = !DILocation(line: 22, column: 5, scope: !255)
!255 = distinct !DILexicalBlock(scope: !250, file: !55, line: 22, column: 5)
!256 = !DILocation(line: 22, column: 5, scope: !257)
!257 = distinct !DILexicalBlock(scope: !255, file: !55, line: 22, column: 5)
!258 = !DILocation(line: 22, column: 5, scope: !259)
!259 = distinct !DILexicalBlock(scope: !257, file: !55, line: 22, column: 5)
!260 = !DILocation(line: 23, column: 5, scope: !250)
!261 = !DILocation(line: 24, column: 1, scope: !250)
!262 = distinct !DISubprogram(name: "rwlock_write_acquire", scope: !57, file: !57, line: 88, type: !263, scopeLine: 89, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2, retainedNodes: !94)
!263 = !DISubroutineType(types: !264)
!264 = !{null, !265}
!265 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !56, size: 32)
!266 = !DILocalVariable(name: "l", arg: 1, scope: !262, file: !57, line: 88, type: !265)
!267 = !DILocation(line: 88, column: 32, scope: !262)
!268 = !DILocation(line: 90, column: 33, scope: !262)
!269 = !DILocation(line: 90, column: 36, scope: !262)
!270 = !DILocation(line: 90, column: 5, scope: !262)
!271 = !DILocation(line: 91, column: 24, scope: !262)
!272 = !DILocation(line: 91, column: 27, scope: !262)
!273 = !DILocation(line: 91, column: 31, scope: !262)
!274 = !DILocation(line: 91, column: 34, scope: !262)
!275 = !DILocation(line: 91, column: 5, scope: !262)
!276 = !DILocation(line: 92, column: 1, scope: !262)
!277 = distinct !DISubprogram(name: "writer_release", scope: !55, file: !55, line: 26, type: !92, scopeLine: 27, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !2, retainedNodes: !94)
!278 = !DILocalVariable(name: "tid", arg: 1, scope: !277, file: !55, line: 26, type: !6)
!279 = !DILocation(line: 26, column: 26, scope: !277)
!280 = !DILocation(line: 28, column: 5, scope: !277)
!281 = !DILocation(line: 28, column: 5, scope: !282)
!282 = distinct !DILexicalBlock(scope: !277, file: !55, line: 28, column: 5)
!283 = !DILocation(line: 28, column: 5, scope: !284)
!284 = distinct !DILexicalBlock(scope: !282, file: !55, line: 28, column: 5)
!285 = !DILocation(line: 28, column: 5, scope: !286)
!286 = distinct !DILexicalBlock(scope: !284, file: !55, line: 28, column: 5)
!287 = !DILocation(line: 29, column: 5, scope: !277)
!288 = !DILocation(line: 30, column: 1, scope: !277)
!289 = distinct !DISubprogram(name: "rwlock_write_release", scope: !57, file: !57, line: 120, type: !263, scopeLine: 121, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2, retainedNodes: !94)
!290 = !DILocalVariable(name: "l", arg: 1, scope: !289, file: !57, line: 120, type: !265)
!291 = !DILocation(line: 120, column: 32, scope: !289)
!292 = !DILocation(line: 122, column: 26, scope: !289)
!293 = !DILocation(line: 122, column: 29, scope: !289)
!294 = !DILocation(line: 122, column: 5, scope: !289)
!295 = !DILocation(line: 123, column: 24, scope: !289)
!296 = !DILocation(line: 123, column: 27, scope: !289)
!297 = !DILocation(line: 123, column: 31, scope: !289)
!298 = !DILocation(line: 123, column: 34, scope: !289)
!299 = !DILocation(line: 123, column: 5, scope: !289)
!300 = !DILocation(line: 124, column: 1, scope: !289)
!301 = distinct !DISubprogram(name: "reader_acquire", scope: !55, file: !55, line: 32, type: !92, scopeLine: 33, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !2, retainedNodes: !94)
!302 = !DILocalVariable(name: "tid", arg: 1, scope: !301, file: !55, line: 32, type: !6)
!303 = !DILocation(line: 32, column: 26, scope: !301)
!304 = !DILocation(line: 34, column: 5, scope: !301)
!305 = !DILocation(line: 34, column: 5, scope: !306)
!306 = distinct !DILexicalBlock(scope: !301, file: !55, line: 34, column: 5)
!307 = !DILocation(line: 34, column: 5, scope: !308)
!308 = distinct !DILexicalBlock(scope: !306, file: !55, line: 34, column: 5)
!309 = !DILocation(line: 34, column: 5, scope: !310)
!310 = distinct !DILexicalBlock(scope: !308, file: !55, line: 34, column: 5)
!311 = !DILocation(line: 35, column: 5, scope: !301)
!312 = !DILocation(line: 36, column: 1, scope: !301)
!313 = distinct !DISubprogram(name: "rwlock_read_acquire", scope: !57, file: !57, line: 131, type: !263, scopeLine: 132, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2, retainedNodes: !94)
!314 = !DILocalVariable(name: "l", arg: 1, scope: !313, file: !57, line: 131, type: !265)
!315 = !DILocation(line: 131, column: 31, scope: !313)
!316 = !DILocation(line: 133, column: 29, scope: !313)
!317 = !DILocation(line: 133, column: 32, scope: !313)
!318 = !DILocation(line: 133, column: 5, scope: !313)
!319 = !DILocation(line: 134, column: 24, scope: !313)
!320 = !DILocation(line: 134, column: 27, scope: !313)
!321 = !DILocation(line: 134, column: 5, scope: !313)
!322 = !DILocation(line: 135, column: 1, scope: !313)
!323 = distinct !DISubprogram(name: "reader_release", scope: !55, file: !55, line: 38, type: !92, scopeLine: 39, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !2, retainedNodes: !94)
!324 = !DILocalVariable(name: "tid", arg: 1, scope: !323, file: !55, line: 38, type: !6)
!325 = !DILocation(line: 38, column: 26, scope: !323)
!326 = !DILocation(line: 40, column: 5, scope: !323)
!327 = !DILocation(line: 40, column: 5, scope: !328)
!328 = distinct !DILexicalBlock(scope: !323, file: !55, line: 40, column: 5)
!329 = !DILocation(line: 40, column: 5, scope: !330)
!330 = distinct !DILexicalBlock(scope: !328, file: !55, line: 40, column: 5)
!331 = !DILocation(line: 40, column: 5, scope: !332)
!332 = distinct !DILexicalBlock(scope: !330, file: !55, line: 40, column: 5)
!333 = !DILocation(line: 41, column: 5, scope: !323)
!334 = !DILocation(line: 42, column: 1, scope: !323)
!335 = distinct !DISubprogram(name: "rwlock_read_release", scope: !57, file: !57, line: 157, type: !263, scopeLine: 158, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2, retainedNodes: !94)
!336 = !DILocalVariable(name: "l", arg: 1, scope: !335, file: !57, line: 157, type: !265)
!337 = !DILocation(line: 157, column: 31, scope: !335)
!338 = !DILocation(line: 159, column: 24, scope: !335)
!339 = !DILocation(line: 159, column: 27, scope: !335)
!340 = !DILocation(line: 159, column: 5, scope: !335)
!341 = !DILocation(line: 160, column: 1, scope: !335)
!342 = distinct !DISubprogram(name: "vatomic32_await_eq_set_rlx", scope: !343, file: !343, line: 7516, type: !344, scopeLine: 7517, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2, retainedNodes: !94)
!343 = !DIFile(filename: "libvsync/include/vsync/atomic/internal/fallback.h", directory: "/opt", checksumkind: CSK_MD5, checksum: "c23435a61c20c52067ad3a797590fbbd")
!344 = !DISubroutineType(types: !345)
!345 = !{!6, !346, !6, !6}
!346 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !62, size: 32)
!347 = !DILocalVariable(name: "a", arg: 1, scope: !342, file: !343, line: 7516, type: !346)
!348 = !DILocation(line: 7516, column: 41, scope: !342)
!349 = !DILocalVariable(name: "c", arg: 2, scope: !342, file: !343, line: 7516, type: !6)
!350 = !DILocation(line: 7516, column: 54, scope: !342)
!351 = !DILocalVariable(name: "v", arg: 3, scope: !342, file: !343, line: 7516, type: !6)
!352 = !DILocation(line: 7516, column: 67, scope: !342)
!353 = !DILocation(line: 7518, column: 5, scope: !342)
!354 = !DILocation(line: 7519, column: 38, scope: !355)
!355 = distinct !DILexicalBlock(scope: !342, file: !343, line: 7518, column: 8)
!356 = !DILocation(line: 7519, column: 41, scope: !355)
!357 = !DILocation(line: 7519, column: 15, scope: !355)
!358 = !DILocation(line: 7520, column: 5, scope: !355)
!359 = !DILocation(line: 7520, column: 36, scope: !342)
!360 = !DILocation(line: 7520, column: 39, scope: !342)
!361 = !DILocation(line: 7520, column: 42, scope: !342)
!362 = !DILocation(line: 7520, column: 14, scope: !342)
!363 = !DILocation(line: 7520, column: 48, scope: !342)
!364 = !DILocation(line: 7520, column: 45, scope: !342)
!365 = distinct !{!365, !353, !366, !170}
!366 = !DILocation(line: 7520, column: 49, scope: !342)
!367 = !DILocation(line: 7521, column: 12, scope: !342)
!368 = !DILocation(line: 7521, column: 5, scope: !342)
!369 = distinct !DISubprogram(name: "semaphore_acquire", scope: !69, file: !69, line: 55, type: !370, scopeLine: 56, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2, retainedNodes: !94)
!370 = !DISubroutineType(types: !371)
!371 = !{null, !372, !6}
!372 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !68, size: 32)
!373 = !DILocalVariable(name: "s", arg: 1, scope: !369, file: !69, line: 55, type: !372)
!374 = !DILocation(line: 55, column: 32, scope: !369)
!375 = !DILocalVariable(name: "i", arg: 2, scope: !369, file: !69, line: 55, type: !6)
!376 = !DILocation(line: 55, column: 45, scope: !369)
!377 = !DILocation(line: 60, column: 33, scope: !369)
!378 = !DILocation(line: 60, column: 36, scope: !369)
!379 = !DILocation(line: 60, column: 39, scope: !369)
!380 = !DILocation(line: 60, column: 42, scope: !369)
!381 = !DILocation(line: 60, column: 5, scope: !369)
!382 = !DILocation(line: 61, column: 1, scope: !369)
!383 = distinct !DISubprogram(name: "vatomic32_await_eq_rlx", scope: !343, file: !343, line: 4407, type: !384, scopeLine: 4408, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2, retainedNodes: !94)
!384 = !DISubroutineType(types: !385)
!385 = !{!6, !346, !6}
!386 = !DILocalVariable(name: "a", arg: 1, scope: !383, file: !343, line: 4407, type: !346)
!387 = !DILocation(line: 4407, column: 37, scope: !383)
!388 = !DILocalVariable(name: "c", arg: 2, scope: !383, file: !343, line: 4407, type: !6)
!389 = !DILocation(line: 4407, column: 50, scope: !383)
!390 = !DILocalVariable(name: "ret", scope: !383, file: !343, line: 4409, type: !6)
!391 = !DILocation(line: 4409, column: 15, scope: !383)
!392 = !DILocation(line: 4409, column: 21, scope: !383)
!393 = !DILocalVariable(name: "o", scope: !383, file: !343, line: 4410, type: !6)
!394 = !DILocation(line: 4410, column: 15, scope: !383)
!395 = !DILocation(line: 4411, column: 5, scope: !396)
!396 = distinct !DILexicalBlock(scope: !383, file: !343, line: 4411, column: 5)
!397 = !DILocation(line: 4411, column: 5, scope: !398)
!398 = distinct !DILexicalBlock(scope: !396, file: !343, line: 4411, column: 5)
!399 = !DILocation(line: 4412, column: 9, scope: !400)
!400 = distinct !DILexicalBlock(scope: !398, file: !343, line: 4411, column: 52)
!401 = !DILocation(line: 4412, column: 9, scope: !402)
!402 = distinct !DILexicalBlock(scope: !400, file: !343, line: 4412, column: 9)
!403 = !DILocation(line: 4413, column: 15, scope: !400)
!404 = !DILocation(line: 4413, column: 13, scope: !400)
!405 = !DILocation(line: 4414, column: 5, scope: !400)
!406 = distinct !{!406, !395, !407, !170}
!407 = !DILocation(line: 4414, column: 5, scope: !396)
!408 = !DILocation(line: 4415, column: 12, scope: !383)
!409 = !DILocation(line: 4415, column: 5, scope: !383)
!410 = distinct !DISubprogram(name: "vatomic32_cmpxchg_rlx", scope: !411, file: !411, line: 1144, type: !344, scopeLine: 1145, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2, retainedNodes: !94)
!411 = !DIFile(filename: "libvsync/include/vsync/atomic/internal/builtins.h", directory: "/opt", checksumkind: CSK_MD5, checksum: "e869ed6c255b7830945962ef2e0d4533")
!412 = !DILocalVariable(name: "a", arg: 1, scope: !410, file: !411, line: 1144, type: !346)
!413 = !DILocation(line: 1144, column: 36, scope: !410)
!414 = !DILocalVariable(name: "e", arg: 2, scope: !410, file: !411, line: 1144, type: !6)
!415 = !DILocation(line: 1144, column: 49, scope: !410)
!416 = !DILocalVariable(name: "v", arg: 3, scope: !410, file: !411, line: 1144, type: !6)
!417 = !DILocation(line: 1144, column: 62, scope: !410)
!418 = !DILocalVariable(name: "exp", scope: !410, file: !411, line: 1146, type: !6)
!419 = !DILocation(line: 1146, column: 15, scope: !410)
!420 = !DILocation(line: 1146, column: 32, scope: !410)
!421 = !DILocation(line: 1147, column: 5, scope: !410)
!422 = !{i64 2147949982}
!423 = !DILocation(line: 1148, column: 34, scope: !410)
!424 = !DILocation(line: 1148, column: 37, scope: !410)
!425 = !DILocation(line: 1148, column: 58, scope: !410)
!426 = !DILocation(line: 1148, column: 5, scope: !410)
!427 = !DILocation(line: 1151, column: 5, scope: !410)
!428 = !{i64 2147950036}
!429 = !DILocation(line: 1152, column: 12, scope: !410)
!430 = !DILocation(line: 1152, column: 5, scope: !410)
!431 = distinct !DISubprogram(name: "verification_loop_begin", scope: !214, file: !214, line: 28, type: !84, scopeLine: 29, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2)
!432 = !DILocation(line: 31, column: 1, scope: !431)
!433 = distinct !DISubprogram(name: "verification_spin_start", scope: !214, file: !214, line: 33, type: !84, scopeLine: 34, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2)
!434 = !DILocation(line: 36, column: 1, scope: !433)
!435 = distinct !DISubprogram(name: "vatomic32_read_rlx", scope: !411, file: !411, line: 201, type: !436, scopeLine: 202, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2, retainedNodes: !94)
!436 = !DISubroutineType(types: !437)
!437 = !{!6, !346}
!438 = !DILocalVariable(name: "a", arg: 1, scope: !435, file: !411, line: 201, type: !346)
!439 = !DILocation(line: 201, column: 33, scope: !435)
!440 = !DILocation(line: 203, column: 5, scope: !435)
!441 = !{i64 2147944602}
!442 = !DILocalVariable(name: "tmp", scope: !435, file: !411, line: 204, type: !6)
!443 = !DILocation(line: 204, column: 15, scope: !435)
!444 = !DILocation(line: 205, column: 10, scope: !435)
!445 = !DILocation(line: 205, column: 13, scope: !435)
!446 = !DILocation(line: 204, column: 32, scope: !435)
!447 = !DILocation(line: 206, column: 5, scope: !435)
!448 = !{i64 2147944648}
!449 = !DILocation(line: 207, column: 12, scope: !435)
!450 = !DILocation(line: 207, column: 5, scope: !435)
!451 = distinct !DISubprogram(name: "verification_spin_end", scope: !214, file: !214, line: 38, type: !452, scopeLine: 39, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2, retainedNodes: !94)
!452 = !DISubroutineType(types: !453)
!453 = !{null, !140}
!454 = !DILocalVariable(name: "v", arg: 1, scope: !451, file: !214, line: 38, type: !140)
!455 = !DILocation(line: 38, column: 27, scope: !451)
!456 = !DILocation(line: 41, column: 1, scope: !451)
!457 = distinct !DISubprogram(name: "vatomic32_await_ge_sub_acq", scope: !343, file: !343, line: 5629, type: !344, scopeLine: 5630, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2, retainedNodes: !94)
!458 = !DILocalVariable(name: "a", arg: 1, scope: !457, file: !343, line: 5629, type: !346)
!459 = !DILocation(line: 5629, column: 41, scope: !457)
!460 = !DILocalVariable(name: "c", arg: 2, scope: !457, file: !343, line: 5629, type: !6)
!461 = !DILocation(line: 5629, column: 54, scope: !457)
!462 = !DILocalVariable(name: "v", arg: 3, scope: !457, file: !343, line: 5629, type: !6)
!463 = !DILocation(line: 5629, column: 67, scope: !457)
!464 = !DILocalVariable(name: "cur", scope: !457, file: !343, line: 5631, type: !6)
!465 = !DILocation(line: 5631, column: 15, scope: !457)
!466 = !DILocalVariable(name: "old", scope: !457, file: !343, line: 5632, type: !6)
!467 = !DILocation(line: 5632, column: 15, scope: !457)
!468 = !DILocation(line: 5632, column: 40, scope: !457)
!469 = !DILocation(line: 5632, column: 21, scope: !457)
!470 = !DILocation(line: 5633, column: 5, scope: !457)
!471 = !DILocation(line: 5634, column: 15, scope: !472)
!472 = distinct !DILexicalBlock(scope: !457, file: !343, line: 5633, column: 8)
!473 = !DILocation(line: 5634, column: 13, scope: !472)
!474 = !DILocation(line: 5635, column: 9, scope: !472)
!475 = !DILocation(line: 5635, column: 18, scope: !472)
!476 = !DILocation(line: 5635, column: 25, scope: !472)
!477 = !DILocation(line: 5635, column: 22, scope: !472)
!478 = !DILocation(line: 5635, column: 16, scope: !472)
!479 = !DILocation(line: 5636, column: 43, scope: !480)
!480 = distinct !DILexicalBlock(scope: !472, file: !343, line: 5635, column: 29)
!481 = !DILocation(line: 5636, column: 46, scope: !480)
!482 = !DILocation(line: 5636, column: 19, scope: !480)
!483 = !DILocation(line: 5636, column: 17, scope: !480)
!484 = distinct !{!484, !474, !485, !170}
!485 = !DILocation(line: 5637, column: 9, scope: !472)
!486 = !DILocation(line: 5638, column: 5, scope: !472)
!487 = !DILocation(line: 5638, column: 43, scope: !457)
!488 = !DILocation(line: 5638, column: 46, scope: !457)
!489 = !DILocation(line: 5638, column: 51, scope: !457)
!490 = !DILocation(line: 5638, column: 57, scope: !457)
!491 = !DILocation(line: 5638, column: 55, scope: !457)
!492 = !DILocation(line: 5638, column: 21, scope: !457)
!493 = !DILocation(line: 5638, column: 19, scope: !457)
!494 = !DILocation(line: 5638, column: 64, scope: !457)
!495 = !DILocation(line: 5638, column: 61, scope: !457)
!496 = distinct !{!496, !470, !497, !170}
!497 = !DILocation(line: 5638, column: 67, scope: !457)
!498 = !DILocation(line: 5639, column: 12, scope: !457)
!499 = !DILocation(line: 5639, column: 5, scope: !457)
!500 = distinct !DISubprogram(name: "vatomic32_await_neq_rlx", scope: !343, file: !343, line: 4268, type: !384, scopeLine: 4269, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2, retainedNodes: !94)
!501 = !DILocalVariable(name: "a", arg: 1, scope: !500, file: !343, line: 4268, type: !346)
!502 = !DILocation(line: 4268, column: 38, scope: !500)
!503 = !DILocalVariable(name: "c", arg: 2, scope: !500, file: !343, line: 4268, type: !6)
!504 = !DILocation(line: 4268, column: 51, scope: !500)
!505 = !DILocalVariable(name: "cur", scope: !500, file: !343, line: 4270, type: !6)
!506 = !DILocation(line: 4270, column: 15, scope: !500)
!507 = !DILocation(line: 4271, column: 5, scope: !508)
!508 = distinct !DILexicalBlock(scope: !500, file: !343, line: 4271, column: 5)
!509 = !DILocation(line: 4271, column: 5, scope: !510)
!510 = distinct !DILexicalBlock(scope: !508, file: !343, line: 4271, column: 5)
!511 = !DILocation(line: 4272, column: 9, scope: !512)
!512 = distinct !DILexicalBlock(scope: !510, file: !343, line: 4271, column: 59)
!513 = !DILocation(line: 4272, column: 9, scope: !514)
!514 = distinct !DILexicalBlock(scope: !512, file: !343, line: 4272, column: 9)
!515 = !DILocation(line: 4273, column: 5, scope: !512)
!516 = distinct !{!516, !507, !517, !170}
!517 = !DILocation(line: 4273, column: 5, scope: !508)
!518 = !DILocation(line: 4274, column: 12, scope: !500)
!519 = !DILocation(line: 4274, column: 5, scope: !500)
!520 = distinct !DISubprogram(name: "vatomic32_cmpxchg_acq", scope: !411, file: !411, line: 1110, type: !344, scopeLine: 1111, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2, retainedNodes: !94)
!521 = !DILocalVariable(name: "a", arg: 1, scope: !520, file: !411, line: 1110, type: !346)
!522 = !DILocation(line: 1110, column: 36, scope: !520)
!523 = !DILocalVariable(name: "e", arg: 2, scope: !520, file: !411, line: 1110, type: !6)
!524 = !DILocation(line: 1110, column: 49, scope: !520)
!525 = !DILocalVariable(name: "v", arg: 3, scope: !520, file: !411, line: 1110, type: !6)
!526 = !DILocation(line: 1110, column: 62, scope: !520)
!527 = !DILocalVariable(name: "exp", scope: !520, file: !411, line: 1112, type: !6)
!528 = !DILocation(line: 1112, column: 15, scope: !520)
!529 = !DILocation(line: 1112, column: 32, scope: !520)
!530 = !DILocation(line: 1113, column: 5, scope: !520)
!531 = !{i64 2147949798}
!532 = !DILocation(line: 1114, column: 34, scope: !520)
!533 = !DILocation(line: 1114, column: 37, scope: !520)
!534 = !DILocation(line: 1114, column: 58, scope: !520)
!535 = !DILocation(line: 1114, column: 5, scope: !520)
!536 = !DILocation(line: 1117, column: 5, scope: !520)
!537 = !{i64 2147949852}
!538 = !DILocation(line: 1118, column: 12, scope: !520)
!539 = !DILocation(line: 1118, column: 5, scope: !520)
!540 = distinct !DISubprogram(name: "vatomic32_write_rlx", scope: !411, file: !411, line: 459, type: !541, scopeLine: 460, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2, retainedNodes: !94)
!541 = !DISubroutineType(types: !542)
!542 = !{null, !346, !6}
!543 = !DILocalVariable(name: "a", arg: 1, scope: !540, file: !411, line: 459, type: !346)
!544 = !DILocation(line: 459, column: 34, scope: !540)
!545 = !DILocalVariable(name: "v", arg: 2, scope: !540, file: !411, line: 459, type: !6)
!546 = !DILocation(line: 459, column: 47, scope: !540)
!547 = !DILocation(line: 461, column: 5, scope: !540)
!548 = !{i64 2147946114}
!549 = !DILocation(line: 462, column: 23, scope: !540)
!550 = !DILocation(line: 462, column: 26, scope: !540)
!551 = !DILocation(line: 462, column: 30, scope: !540)
!552 = !DILocation(line: 462, column: 5, scope: !540)
!553 = !DILocation(line: 463, column: 5, scope: !540)
!554 = !{i64 2147946160}
!555 = !DILocation(line: 464, column: 1, scope: !540)
!556 = distinct !DISubprogram(name: "semaphore_release", scope: !69, file: !69, line: 88, type: !370, scopeLine: 89, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2, retainedNodes: !94)
!557 = !DILocalVariable(name: "s", arg: 1, scope: !556, file: !69, line: 88, type: !372)
!558 = !DILocation(line: 88, column: 32, scope: !556)
!559 = !DILocalVariable(name: "i", arg: 2, scope: !556, file: !69, line: 88, type: !6)
!560 = !DILocation(line: 88, column: 45, scope: !556)
!561 = !DILocation(line: 90, column: 24, scope: !556)
!562 = !DILocation(line: 90, column: 27, scope: !556)
!563 = !DILocation(line: 90, column: 30, scope: !556)
!564 = !DILocation(line: 90, column: 5, scope: !556)
!565 = !DILocation(line: 91, column: 1, scope: !556)
!566 = distinct !DISubprogram(name: "vatomic32_add_rel", scope: !343, file: !343, line: 2304, type: !541, scopeLine: 2305, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2, retainedNodes: !94)
!567 = !DILocalVariable(name: "a", arg: 1, scope: !566, file: !343, line: 2304, type: !346)
!568 = !DILocation(line: 2304, column: 32, scope: !566)
!569 = !DILocalVariable(name: "v", arg: 2, scope: !566, file: !343, line: 2304, type: !6)
!570 = !DILocation(line: 2304, column: 45, scope: !566)
!571 = !DILocation(line: 2306, column: 33, scope: !566)
!572 = !DILocation(line: 2306, column: 36, scope: !566)
!573 = !DILocation(line: 2306, column: 11, scope: !566)
!574 = !DILocation(line: 2307, column: 1, scope: !566)
!575 = distinct !DISubprogram(name: "vatomic32_get_add_rel", scope: !411, file: !411, line: 2431, type: !384, scopeLine: 2432, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2, retainedNodes: !94)
!576 = !DILocalVariable(name: "a", arg: 1, scope: !575, file: !411, line: 2431, type: !346)
!577 = !DILocation(line: 2431, column: 36, scope: !575)
!578 = !DILocalVariable(name: "v", arg: 2, scope: !575, file: !411, line: 2431, type: !6)
!579 = !DILocation(line: 2431, column: 49, scope: !575)
!580 = !DILocation(line: 2433, column: 5, scope: !575)
!581 = !{i64 2147957058}
!582 = !DILocalVariable(name: "tmp", scope: !575, file: !411, line: 2434, type: !6)
!583 = !DILocation(line: 2434, column: 15, scope: !575)
!584 = !DILocation(line: 2435, column: 10, scope: !575)
!585 = !DILocation(line: 2435, column: 13, scope: !575)
!586 = !DILocation(line: 2435, column: 17, scope: !575)
!587 = !DILocation(line: 2434, column: 32, scope: !575)
!588 = !DILocation(line: 2436, column: 5, scope: !575)
!589 = !{i64 2147957104}
!590 = !DILocation(line: 2437, column: 12, scope: !575)
!591 = !DILocation(line: 2437, column: 5, scope: !575)
