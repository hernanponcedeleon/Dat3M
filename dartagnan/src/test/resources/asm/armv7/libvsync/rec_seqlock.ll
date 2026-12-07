; ModuleID = '/opt/libvsync/test/spinlock/rec_seqlock.c'
source_filename = "/opt/libvsync/test/spinlock/rec_seqlock.c"
target datalayout = "e-m:e-p:32:32-Fi8-i64:64-v128:64:128-a:0:32-n32-S64"
target triple = "armv7-unknown-linux-gnueabihf"

%struct.rec_seqlock_s = type { %struct.seqlock_s, %struct.vatomic32_s, i32 }
%struct.seqlock_s = type { %struct.vatomic32_s }
%struct.vatomic32_s = type { i32 }

@lock = dso_local global %struct.rec_seqlock_s zeroinitializer, align 4, !dbg !0
@g_cs_x = dso_local global i32 0, align 4, !dbg !49
@g_cs_y = dso_local global i32 0, align 4, !dbg !51
@.str = private unnamed_addr constant [7 x i8] c"a == b\00", align 1, !dbg !17
@.str.1 = private unnamed_addr constant [42 x i8] c"/opt/libvsync/test/spinlock/rec_seqlock.c\00", align 1, !dbg !24
@__PRETTY_FUNCTION__.reader_cs = private unnamed_addr constant [26 x i8] c"void reader_cs(vuint32_t)\00", align 1, !dbg !29
@.str.2 = private unnamed_addr constant [13 x i8] c"(s % 2) == 0\00", align 1, !dbg !35
@.str.3 = private unnamed_addr constant [7 x i8] c"x == y\00", align 1, !dbg !40
@__PRETTY_FUNCTION__.fini = private unnamed_addr constant [16 x i8] c"void fini(void)\00", align 1, !dbg !42
@.str.4 = private unnamed_addr constant [7 x i8] c"x == 2\00", align 1, !dbg !47
@.str.5 = private unnamed_addr constant [23 x i8] c"this value is reserved\00", align 1, !dbg !53
@.str.6 = private unnamed_addr constant [48 x i8] c"id != (4294967295U) && \22this value is reserved\22\00", align 1, !dbg !59
@.str.7 = private unnamed_addr constant [51 x i8] c"/opt/libvsync/include/vsync/spinlock/rec_seqlock.h\00", align 1, !dbg !64
@__PRETTY_FUNCTION__.rec_seqlock_acquire = private unnamed_addr constant [53 x i8] c"void rec_seqlock_acquire(rec_seqlock_t *, vuint32_t)\00", align 1, !dbg !69
@.str.8 = private unnamed_addr constant [21 x i8] c"(((count)&1U) == 0U)\00", align 1, !dbg !74
@.str.9 = private unnamed_addr constant [47 x i8] c"/opt/libvsync/include/vsync/spinlock/seqlock.h\00", align 1, !dbg !80
@__PRETTY_FUNCTION__._seqlock_await_even = private unnamed_addr constant [44 x i8] c"seqvalue_t _seqlock_await_even(seqlock_t *)\00", align 1, !dbg !85
@.str.10 = private unnamed_addr constant [27 x i8] c"(cur_val & 0x1UL) == 0x1UL\00", align 1, !dbg !90
@__PRETTY_FUNCTION__.seqlock_release = private unnamed_addr constant [34 x i8] c"void seqlock_release(seqlock_t *)\00", align 1, !dbg !95
@.str.11 = private unnamed_addr constant [18 x i8] c"(((sv)&1U) == 0U)\00", align 1, !dbg !100
@__PRETTY_FUNCTION__.seqlock_rend = private unnamed_addr constant [46 x i8] c"vbool_t seqlock_rend(seqlock_t *, seqvalue_t)\00", align 1, !dbg !105

; Function Attrs: noinline nounwind optnone
define dso_local void @post() #0 !dbg !133 {
  ret void, !dbg !137
}

; Function Attrs: noinline nounwind optnone
define dso_local void @check() #0 !dbg !138 {
  ret void, !dbg !139
}

; Function Attrs: noinline nounwind optnone
define dso_local void @writer_acquire(i32 noundef %0) #0 !dbg !140 {
  %2 = alloca i32, align 4
  store i32 %0, ptr %2, align 4
    #dbg_declare(ptr %2, !144, !DIExpression(), !145)
  br label %3, !dbg !146

3:                                                ; preds = %1
  br label %4, !dbg !147

4:                                                ; preds = %3
  %5 = load i32, ptr %2, align 4, !dbg !149
  br label %6, !dbg !149

6:                                                ; preds = %4
  br label %7, !dbg !151

7:                                                ; preds = %6
  br label %8, !dbg !149

8:                                                ; preds = %7
  br label %9, !dbg !147

9:                                                ; preds = %8
  ret void, !dbg !153
}

; Function Attrs: noinline nounwind optnone
define dso_local void @writer_release(i32 noundef %0) #0 !dbg !154 {
  %2 = alloca i32, align 4
  store i32 %0, ptr %2, align 4
    #dbg_declare(ptr %2, !155, !DIExpression(), !156)
  br label %3, !dbg !157

3:                                                ; preds = %1
  br label %4, !dbg !158

4:                                                ; preds = %3
  %5 = load i32, ptr %2, align 4, !dbg !160
  br label %6, !dbg !160

6:                                                ; preds = %4
  br label %7, !dbg !162

7:                                                ; preds = %6
  br label %8, !dbg !160

8:                                                ; preds = %7
  br label %9, !dbg !158

9:                                                ; preds = %8
  ret void, !dbg !164
}

; Function Attrs: noinline nounwind optnone
define dso_local void @reader_acquire(i32 noundef %0) #0 !dbg !165 {
  %2 = alloca i32, align 4
  store i32 %0, ptr %2, align 4
    #dbg_declare(ptr %2, !166, !DIExpression(), !167)
  br label %3, !dbg !168

3:                                                ; preds = %1
  br label %4, !dbg !169

4:                                                ; preds = %3
  %5 = load i32, ptr %2, align 4, !dbg !171
  br label %6, !dbg !171

6:                                                ; preds = %4
  br label %7, !dbg !173

7:                                                ; preds = %6
  br label %8, !dbg !171

8:                                                ; preds = %7
  br label %9, !dbg !169

9:                                                ; preds = %8
  ret void, !dbg !175
}

; Function Attrs: noinline nounwind optnone
define dso_local void @reader_release(i32 noundef %0) #0 !dbg !176 {
  %2 = alloca i32, align 4
  store i32 %0, ptr %2, align 4
    #dbg_declare(ptr %2, !177, !DIExpression(), !178)
  br label %3, !dbg !179

3:                                                ; preds = %1
  br label %4, !dbg !180

4:                                                ; preds = %3
  %5 = load i32, ptr %2, align 4, !dbg !182
  br label %6, !dbg !182

6:                                                ; preds = %4
  br label %7, !dbg !184

7:                                                ; preds = %6
  br label %8, !dbg !182

8:                                                ; preds = %7
  br label %9, !dbg !180

9:                                                ; preds = %8
  ret void, !dbg !186
}

; Function Attrs: noinline nounwind optnone
define dso_local i32 @main() #0 !dbg !187 {
  %1 = alloca i32, align 4
  %2 = alloca [4 x i32], align 4
  %3 = alloca i32, align 4
  %4 = alloca i32, align 4
  %5 = alloca i32, align 4
  store i32 0, ptr %1, align 4
    #dbg_declare(ptr %2, !191, !DIExpression(), !198)
  call void @init(), !dbg !199
  call void @verification_loop_bound(i32 noundef 3), !dbg !200
    #dbg_declare(ptr %3, !201, !DIExpression(), !203)
  store i32 0, ptr %3, align 4, !dbg !203
  br label %6, !dbg !204

6:                                                ; preds = %15, %0
  %7 = load i32, ptr %3, align 4, !dbg !205
  %8 = icmp ult i32 %7, 2, !dbg !207
  br i1 %8, label %9, label %18, !dbg !208

9:                                                ; preds = %6
  %10 = load i32, ptr %3, align 4, !dbg !209
  %11 = getelementptr inbounds [4 x i32], ptr %2, i32 0, i32 %10, !dbg !211
  %12 = load i32, ptr %3, align 4, !dbg !212
  %13 = inttoptr i32 %12 to ptr, !dbg !213
  %14 = call i32 @pthread_create(ptr noundef %11, ptr noundef null, ptr noundef @writer, ptr noundef %13) #4, !dbg !214
  br label %15, !dbg !215

15:                                               ; preds = %9
  %16 = load i32, ptr %3, align 4, !dbg !216
  %17 = add i32 %16, 1, !dbg !216
  store i32 %17, ptr %3, align 4, !dbg !216
  br label %6, !dbg !217, !llvm.loop !218

18:                                               ; preds = %6
  call void @verification_loop_bound(i32 noundef 5), !dbg !221
    #dbg_declare(ptr %4, !222, !DIExpression(), !224)
  store i32 2, ptr %4, align 4, !dbg !224
  br label %19, !dbg !225

19:                                               ; preds = %28, %18
  %20 = load i32, ptr %4, align 4, !dbg !226
  %21 = icmp ult i32 %20, 4, !dbg !228
  br i1 %21, label %22, label %31, !dbg !229

22:                                               ; preds = %19
  %23 = load i32, ptr %4, align 4, !dbg !230
  %24 = getelementptr inbounds [4 x i32], ptr %2, i32 0, i32 %23, !dbg !232
  %25 = load i32, ptr %4, align 4, !dbg !233
  %26 = inttoptr i32 %25 to ptr, !dbg !234
  %27 = call i32 @pthread_create(ptr noundef %24, ptr noundef null, ptr noundef @reader, ptr noundef %26) #4, !dbg !235
  br label %28, !dbg !236

28:                                               ; preds = %22
  %29 = load i32, ptr %4, align 4, !dbg !237
  %30 = add i32 %29, 1, !dbg !237
  store i32 %30, ptr %4, align 4, !dbg !237
  br label %19, !dbg !238, !llvm.loop !239

31:                                               ; preds = %19
  call void @post(), !dbg !241
  call void @verification_loop_bound(i32 noundef 5), !dbg !242
    #dbg_declare(ptr %5, !243, !DIExpression(), !245)
  store i32 0, ptr %5, align 4, !dbg !245
  br label %32, !dbg !246

32:                                               ; preds = %40, %31
  %33 = load i32, ptr %5, align 4, !dbg !247
  %34 = icmp ult i32 %33, 4, !dbg !249
  br i1 %34, label %35, label %43, !dbg !250

35:                                               ; preds = %32
  %36 = load i32, ptr %5, align 4, !dbg !251
  %37 = getelementptr inbounds [4 x i32], ptr %2, i32 0, i32 %36, !dbg !253
  %38 = load i32, ptr %37, align 4, !dbg !253
  %39 = call i32 @pthread_join(i32 noundef %38, ptr noundef null), !dbg !254
  br label %40, !dbg !255

40:                                               ; preds = %35
  %41 = load i32, ptr %5, align 4, !dbg !256
  %42 = add i32 %41, 1, !dbg !256
  store i32 %42, ptr %5, align 4, !dbg !256
  br label %32, !dbg !257, !llvm.loop !258

43:                                               ; preds = %32
  call void @check(), !dbg !260
  call void @fini(), !dbg !261
  ret i32 0, !dbg !262
}

; Function Attrs: noinline nounwind optnone
define dso_local void @init() #0 !dbg !263 {
  call void @rec_seqlock_init(ptr noundef @lock), !dbg !264
  ret void, !dbg !265
}

; Function Attrs: noinline nounwind optnone
define internal void @verification_loop_bound(i32 noundef %0) #0 !dbg !266 {
  %2 = alloca i32, align 4
  store i32 %0, ptr %2, align 4
    #dbg_declare(ptr %2, !268, !DIExpression(), !269)
  %3 = load i32, ptr %2, align 4, !dbg !270
  call void @__VERIFIER_loop_bound(i32 noundef %3), !dbg !271
  ret void, !dbg !272
}

; Function Attrs: nounwind
declare i32 @pthread_create(ptr noundef, ptr noundef, ptr noundef, ptr noundef) #1

; Function Attrs: noinline nounwind optnone
define internal ptr @writer(ptr noundef %0) #0 !dbg !273 {
  %2 = alloca ptr, align 4
  %3 = alloca i32, align 4
  store ptr %0, ptr %2, align 4
    #dbg_declare(ptr %2, !276, !DIExpression(), !277)
    #dbg_declare(ptr %3, !278, !DIExpression(), !279)
  %4 = load ptr, ptr %2, align 4, !dbg !280
  %5 = ptrtoint ptr %4 to i32, !dbg !281
  store i32 %5, ptr %3, align 4, !dbg !279
  %6 = load i32, ptr %3, align 4, !dbg !282
  call void @writer_acquire(i32 noundef %6), !dbg !283
  %7 = load i32, ptr %3, align 4, !dbg !284
  call void @writer_cs(i32 noundef %7), !dbg !285
  %8 = load i32, ptr %3, align 4, !dbg !286
  call void @writer_release(i32 noundef %8), !dbg !287
  ret ptr null, !dbg !288
}

; Function Attrs: noinline nounwind optnone
define internal ptr @reader(ptr noundef %0) #0 !dbg !289 {
  %2 = alloca ptr, align 4
  %3 = alloca i32, align 4
  store ptr %0, ptr %2, align 4
    #dbg_declare(ptr %2, !290, !DIExpression(), !291)
    #dbg_declare(ptr %3, !292, !DIExpression(), !293)
  %4 = load ptr, ptr %2, align 4, !dbg !294
  %5 = ptrtoint ptr %4 to i32, !dbg !295
  store i32 %5, ptr %3, align 4, !dbg !293
  %6 = load i32, ptr %3, align 4, !dbg !296
  call void @reader_acquire(i32 noundef %6), !dbg !297
  %7 = load i32, ptr %3, align 4, !dbg !298
  call void @reader_cs(i32 noundef %7), !dbg !299
  %8 = load i32, ptr %3, align 4, !dbg !300
  call void @reader_release(i32 noundef %8), !dbg !301
  ret ptr null, !dbg !302
}

declare i32 @pthread_join(i32 noundef, ptr noundef) #2

; Function Attrs: noinline nounwind optnone
define dso_local void @fini() #0 !dbg !303 {
  %1 = alloca i32, align 4
  %2 = alloca i32, align 4
    #dbg_declare(ptr %1, !304, !DIExpression(), !305)
  %3 = load i32, ptr @g_cs_x, align 4, !dbg !306
  store i32 %3, ptr %1, align 4, !dbg !305
    #dbg_declare(ptr %2, !307, !DIExpression(), !308)
  %4 = load i32, ptr @g_cs_y, align 4, !dbg !309
  store i32 %4, ptr %2, align 4, !dbg !308
  %5 = load i32, ptr %1, align 4, !dbg !310
  %6 = load i32, ptr %2, align 4, !dbg !310
  %7 = icmp eq i32 %5, %6, !dbg !310
  br i1 %7, label %8, label %9, !dbg !313

8:                                                ; preds = %0
  br label %10, !dbg !313

9:                                                ; preds = %0
  call void @__assert_fail(ptr noundef @.str.3, ptr noundef @.str.1, i32 noundef 80, ptr noundef @__PRETTY_FUNCTION__.fini) #5, !dbg !310
  unreachable, !dbg !310

10:                                               ; preds = %8
  %11 = load i32, ptr %1, align 4, !dbg !314
  %12 = icmp eq i32 %11, 2, !dbg !314
  br i1 %12, label %13, label %14, !dbg !317

13:                                               ; preds = %10
  br label %15, !dbg !317

14:                                               ; preds = %10
  call void @__assert_fail(ptr noundef @.str.4, ptr noundef @.str.1, i32 noundef 81, ptr noundef @__PRETTY_FUNCTION__.fini) #5, !dbg !314
  unreachable, !dbg !314

15:                                               ; preds = %13
  br label %16, !dbg !318

16:                                               ; preds = %15
  br label %17, !dbg !319

17:                                               ; preds = %16
  %18 = load i32, ptr %1, align 4, !dbg !321
  br label %19, !dbg !321

19:                                               ; preds = %17
  %20 = load i32, ptr %2, align 4, !dbg !323
  br label %21, !dbg !323

21:                                               ; preds = %19
  br label %22, !dbg !325

22:                                               ; preds = %21
  br label %23, !dbg !323

23:                                               ; preds = %22
  br label %24, !dbg !321

24:                                               ; preds = %23
  br label %25, !dbg !319

25:                                               ; preds = %24
  ret void, !dbg !327
}

; Function Attrs: noinline nounwind optnone
define dso_local void @writer_cs(i32 noundef %0) #0 !dbg !328 {
  %2 = alloca i32, align 4
  %3 = alloca i32, align 4
  store i32 %0, ptr %2, align 4
    #dbg_declare(ptr %2, !329, !DIExpression(), !330)
    #dbg_declare(ptr %3, !331, !DIExpression(), !335)
  store i32 0, ptr %3, align 4, !dbg !335
  call void @verification_loop_bound(i32 noundef 3), !dbg !336
  store i32 0, ptr %3, align 4, !dbg !337
  br label %4, !dbg !339

4:                                                ; preds = %9, %1
  %5 = load i32, ptr %3, align 4, !dbg !340
  %6 = icmp ult i32 %5, 2, !dbg !342
  br i1 %6, label %7, label %12, !dbg !343

7:                                                ; preds = %4
  %8 = load i32, ptr %2, align 4, !dbg !344
  call void @rec_seqlock_acquire(ptr noundef @lock, i32 noundef %8), !dbg !346
  br label %9, !dbg !347

9:                                                ; preds = %7
  %10 = load i32, ptr %3, align 4, !dbg !348
  %11 = add i32 %10, 1, !dbg !348
  store i32 %11, ptr %3, align 4, !dbg !348
  br label %4, !dbg !349, !llvm.loop !350

12:                                               ; preds = %4
  %13 = load i32, ptr @g_cs_x, align 4, !dbg !352
  %14 = add i32 %13, 1, !dbg !352
  store i32 %14, ptr @g_cs_x, align 4, !dbg !352
  %15 = load i32, ptr @g_cs_y, align 4, !dbg !353
  %16 = add i32 %15, 1, !dbg !353
  store i32 %16, ptr @g_cs_y, align 4, !dbg !353
  call void @verification_loop_bound(i32 noundef 3), !dbg !354
  store i32 0, ptr %3, align 4, !dbg !355
  br label %17, !dbg !357

17:                                               ; preds = %21, %12
  %18 = load i32, ptr %3, align 4, !dbg !358
  %19 = icmp ult i32 %18, 2, !dbg !360
  br i1 %19, label %20, label %24, !dbg !361

20:                                               ; preds = %17
  call void @rec_seqlock_release(ptr noundef @lock), !dbg !362
  br label %21, !dbg !364

21:                                               ; preds = %20
  %22 = load i32, ptr %3, align 4, !dbg !365
  %23 = add i32 %22, 1, !dbg !365
  store i32 %23, ptr %3, align 4, !dbg !365
  br label %17, !dbg !366, !llvm.loop !367

24:                                               ; preds = %17
  ret void, !dbg !369
}

; Function Attrs: noinline nounwind optnone
define internal void @rec_seqlock_acquire(ptr noundef %0, i32 noundef %1) #0 !dbg !370 {
  %3 = alloca ptr, align 4
  %4 = alloca i32, align 4
  store ptr %0, ptr %3, align 4
    #dbg_declare(ptr %3, !374, !DIExpression(), !375)
  store i32 %1, ptr %4, align 4
    #dbg_declare(ptr %4, !376, !DIExpression(), !375)
  %5 = load i32, ptr %4, align 4, !dbg !377
  %6 = icmp ne i32 %5, -1, !dbg !377
  br i1 %6, label %7, label %9, !dbg !377

7:                                                ; preds = %2
  br i1 true, label %8, label %9, !dbg !380

8:                                                ; preds = %7
  br label %10, !dbg !380

9:                                                ; preds = %7, %2
  call void @__assert_fail(ptr noundef @.str.6, ptr noundef @.str.7, i32 noundef 33, ptr noundef @__PRETTY_FUNCTION__.rec_seqlock_acquire) #5, !dbg !377
  unreachable, !dbg !377

10:                                               ; preds = %8
  %11 = load ptr, ptr %3, align 4, !dbg !381
  %12 = getelementptr inbounds %struct.rec_seqlock_s, ptr %11, i32 0, i32 1, !dbg !381
  %13 = call i32 @vatomic32_read_rlx(ptr noundef %12), !dbg !381
  %14 = load i32, ptr %4, align 4, !dbg !381
  %15 = icmp eq i32 %13, %14, !dbg !381
  br i1 %15, label %16, label %21, !dbg !375

16:                                               ; preds = %10
  %17 = load ptr, ptr %3, align 4, !dbg !383
  %18 = getelementptr inbounds %struct.rec_seqlock_s, ptr %17, i32 0, i32 2, !dbg !383
  %19 = load i32, ptr %18, align 4, !dbg !383
  %20 = add i32 %19, 1, !dbg !383
  store i32 %20, ptr %18, align 4, !dbg !383
  br label %27, !dbg !383

21:                                               ; preds = %10
  %22 = load ptr, ptr %3, align 4, !dbg !375
  %23 = getelementptr inbounds %struct.rec_seqlock_s, ptr %22, i32 0, i32 0, !dbg !375
  call void @seqlock_acquire(ptr noundef %23), !dbg !375
  %24 = load ptr, ptr %3, align 4, !dbg !375
  %25 = getelementptr inbounds %struct.rec_seqlock_s, ptr %24, i32 0, i32 1, !dbg !375
  %26 = load i32, ptr %4, align 4, !dbg !375
  call void @vatomic32_write_rlx(ptr noundef %25, i32 noundef %26), !dbg !375
  br label %27, !dbg !375

27:                                               ; preds = %21, %16
  ret void, !dbg !375
}

; Function Attrs: noinline nounwind optnone
define internal void @rec_seqlock_release(ptr noundef %0) #0 !dbg !385 {
  %2 = alloca ptr, align 4
  store ptr %0, ptr %2, align 4
    #dbg_declare(ptr %2, !388, !DIExpression(), !389)
  %3 = load ptr, ptr %2, align 4, !dbg !390
  %4 = getelementptr inbounds %struct.rec_seqlock_s, ptr %3, i32 0, i32 2, !dbg !390
  %5 = load i32, ptr %4, align 4, !dbg !390
  %6 = icmp eq i32 %5, 0, !dbg !390
  br i1 %6, label %7, label %12, !dbg !389

7:                                                ; preds = %1
  %8 = load ptr, ptr %2, align 4, !dbg !392
  %9 = getelementptr inbounds %struct.rec_seqlock_s, ptr %8, i32 0, i32 1, !dbg !392
  call void @vatomic32_write_rlx(ptr noundef %9, i32 noundef -1), !dbg !392
  %10 = load ptr, ptr %2, align 4, !dbg !392
  %11 = getelementptr inbounds %struct.rec_seqlock_s, ptr %10, i32 0, i32 0, !dbg !392
  call void @seqlock_release(ptr noundef %11), !dbg !392
  br label %17, !dbg !392

12:                                               ; preds = %1
  %13 = load ptr, ptr %2, align 4, !dbg !394
  %14 = getelementptr inbounds %struct.rec_seqlock_s, ptr %13, i32 0, i32 2, !dbg !394
  %15 = load i32, ptr %14, align 4, !dbg !394
  %16 = add i32 %15, -1, !dbg !394
  store i32 %16, ptr %14, align 4, !dbg !394
  br label %17

17:                                               ; preds = %12, %7
  ret void, !dbg !389
}

; Function Attrs: noinline nounwind optnone
define dso_local void @reader_cs(i32 noundef %0) #0 !dbg !396 {
  %2 = alloca i32, align 4
  %3 = alloca i32, align 4
  %4 = alloca i32, align 4
  %5 = alloca i32, align 4
  %6 = alloca i8, align 1
  store i32 %0, ptr %2, align 4
    #dbg_declare(ptr %2, !397, !DIExpression(), !398)
    #dbg_declare(ptr %3, !399, !DIExpression(), !400)
  store i32 0, ptr %3, align 4, !dbg !400
    #dbg_declare(ptr %4, !401, !DIExpression(), !402)
  store i32 0, ptr %4, align 4, !dbg !402
    #dbg_declare(ptr %5, !403, !DIExpression(), !405)
  store i32 0, ptr %5, align 4, !dbg !405
  br label %7, !dbg !406

7:                                                ; preds = %1
    #dbg_declare(ptr %6, !407, !DIExpression(), !411)
  call void @verification_loop_begin(), !dbg !411
  br label %8, !dbg !411

8:                                                ; preds = %12, %7
  call void @verification_spin_start(), !dbg !412
  %9 = call i32 @rec_seqlock_rbegin(ptr noundef @lock), !dbg !415
  store i32 %9, ptr %5, align 4, !dbg !417
  %10 = load i32, ptr @g_cs_x, align 4, !dbg !418
  store i32 %10, ptr %3, align 4, !dbg !419
  %11 = load i32, ptr @g_cs_y, align 4, !dbg !420
  store i32 %11, ptr %4, align 4, !dbg !421
  br label %12, !dbg !422

12:                                               ; preds = %8
  %13 = load i32, ptr %5, align 4, !dbg !423
  %14 = call zeroext i1 @rec_seqlock_rend(ptr noundef @lock, i32 noundef %13), !dbg !423
  %15 = xor i1 %14, true, !dbg !423
  %16 = zext i1 %15 to i8, !dbg !423
  store i8 %16, ptr %6, align 1, !dbg !423
  %17 = load i8, ptr %6, align 1, !dbg !423
  %18 = trunc i8 %17 to i1, !dbg !423
  %19 = xor i1 %18, true, !dbg !423
  %20 = zext i1 %19 to i32, !dbg !423
  call void @verification_spin_end(i32 noundef %20), !dbg !423
  %21 = load i8, ptr %6, align 1, !dbg !423
  %22 = trunc i8 %21 to i1, !dbg !423
  br i1 %22, label %8, label %23, !dbg !422, !llvm.loop !424

23:                                               ; preds = %12
  br label %24, !dbg !423

24:                                               ; preds = %23
  %25 = load i32, ptr %3, align 4, !dbg !425
  %26 = load i32, ptr %4, align 4, !dbg !425
  %27 = icmp eq i32 %25, %26, !dbg !425
  br i1 %27, label %28, label %29, !dbg !428

28:                                               ; preds = %24
  br label %30, !dbg !428

29:                                               ; preds = %24
  call void @__assert_fail(ptr noundef @.str, ptr noundef @.str.1, i32 noundef 64, ptr noundef @__PRETTY_FUNCTION__.reader_cs) #5, !dbg !425
  unreachable, !dbg !425

30:                                               ; preds = %28
  %31 = load i32, ptr %5, align 4, !dbg !429
  %32 = urem i32 %31, 2, !dbg !429
  %33 = icmp eq i32 %32, 0, !dbg !429
  br i1 %33, label %34, label %35, !dbg !432

34:                                               ; preds = %30
  br label %36, !dbg !432

35:                                               ; preds = %30
  call void @__assert_fail(ptr noundef @.str.2, ptr noundef @.str.1, i32 noundef 65, ptr noundef @__PRETTY_FUNCTION__.reader_cs) #5, !dbg !429
  unreachable, !dbg !429

36:                                               ; preds = %34
  br label %37, !dbg !433

37:                                               ; preds = %36
  br label %38, !dbg !434

38:                                               ; preds = %37
  %39 = load i32, ptr %2, align 4, !dbg !436
  br label %40, !dbg !436

40:                                               ; preds = %38
  %41 = load i32, ptr %3, align 4, !dbg !438
  br label %42, !dbg !438

42:                                               ; preds = %40
  %43 = load i32, ptr %4, align 4, !dbg !440
  br label %44, !dbg !440

44:                                               ; preds = %42
  br label %45, !dbg !442

45:                                               ; preds = %44
  br label %46, !dbg !440

46:                                               ; preds = %45
  br label %47, !dbg !438

47:                                               ; preds = %46
  br label %48, !dbg !436

48:                                               ; preds = %47
  br label %49, !dbg !434

49:                                               ; preds = %48
  ret void, !dbg !444
}

; Function Attrs: noinline nounwind optnone
define internal void @verification_loop_begin() #0 !dbg !445 {
  ret void, !dbg !446
}

; Function Attrs: noinline nounwind optnone
define internal void @verification_spin_start() #0 !dbg !447 {
  ret void, !dbg !448
}

; Function Attrs: noinline nounwind optnone
define internal i32 @rec_seqlock_rbegin(ptr noundef %0) #0 !dbg !449 {
  %2 = alloca ptr, align 4
  store ptr %0, ptr %2, align 4
    #dbg_declare(ptr %2, !452, !DIExpression(), !453)
  %3 = load ptr, ptr %2, align 4, !dbg !454
  %4 = getelementptr inbounds %struct.rec_seqlock_s, ptr %3, i32 0, i32 0, !dbg !455
  %5 = call i32 @seqlock_rbegin(ptr noundef %4), !dbg !456
  ret i32 %5, !dbg !457
}

; Function Attrs: noinline nounwind optnone
define internal zeroext i1 @rec_seqlock_rend(ptr noundef %0, i32 noundef %1) #0 !dbg !458 {
  %3 = alloca ptr, align 4
  %4 = alloca i32, align 4
  store ptr %0, ptr %3, align 4
    #dbg_declare(ptr %3, !461, !DIExpression(), !462)
  store i32 %1, ptr %4, align 4
    #dbg_declare(ptr %4, !463, !DIExpression(), !464)
  %5 = load ptr, ptr %3, align 4, !dbg !465
  %6 = getelementptr inbounds %struct.rec_seqlock_s, ptr %5, i32 0, i32 0, !dbg !466
  %7 = load i32, ptr %4, align 4, !dbg !467
  %8 = call zeroext i1 @seqlock_rend(ptr noundef %6, i32 noundef %7), !dbg !468
  ret i1 %8, !dbg !469
}

; Function Attrs: noinline nounwind optnone
define internal void @verification_spin_end(i32 noundef %0) #0 !dbg !470 {
  %2 = alloca i32, align 4
  store i32 %0, ptr %2, align 4
    #dbg_declare(ptr %2, !473, !DIExpression(), !474)
  ret void, !dbg !475
}

; Function Attrs: cold noreturn nounwind
declare void @__assert_fail(ptr noundef, ptr noundef, i32 noundef, ptr noundef) #3

; Function Attrs: noinline nounwind optnone
define internal void @rec_seqlock_init(ptr noundef %0) #0 !dbg !476 {
  %2 = alloca ptr, align 4
  store ptr %0, ptr %2, align 4
    #dbg_declare(ptr %2, !477, !DIExpression(), !478)
  %3 = load ptr, ptr %2, align 4, !dbg !478
  %4 = getelementptr inbounds %struct.rec_seqlock_s, ptr %3, i32 0, i32 0, !dbg !478
  call void @seqlock_init(ptr noundef %4), !dbg !478
  %5 = load ptr, ptr %2, align 4, !dbg !478
  %6 = getelementptr inbounds %struct.rec_seqlock_s, ptr %5, i32 0, i32 1, !dbg !478
  call void @vatomic32_init(ptr noundef %6, i32 noundef -1), !dbg !478
  %7 = load ptr, ptr %2, align 4, !dbg !478
  %8 = getelementptr inbounds %struct.rec_seqlock_s, ptr %7, i32 0, i32 2, !dbg !478
  store i32 0, ptr %8, align 4, !dbg !478
  ret void, !dbg !478
}

declare void @__VERIFIER_loop_bound(i32 noundef) #2

; Function Attrs: noinline nounwind optnone
define internal i32 @vatomic32_read_rlx(ptr noundef %0) #0 !dbg !479 {
  %2 = alloca ptr, align 4
  %3 = alloca i32, align 4
  %4 = alloca i32, align 4
  store ptr %0, ptr %2, align 4
    #dbg_declare(ptr %2, !484, !DIExpression(), !485)
  call void asm sideeffect "", "~{memory}"() #4, !dbg !486, !srcloc !487
    #dbg_declare(ptr %3, !488, !DIExpression(), !489)
  %5 = load ptr, ptr %2, align 4, !dbg !490
  %6 = getelementptr inbounds %struct.vatomic32_s, ptr %5, i32 0, i32 0, !dbg !491
  %7 = load atomic i32, ptr %6 monotonic, align 4, !dbg !492
  store i32 %7, ptr %4, align 4, !dbg !492
  %8 = load i32, ptr %4, align 4, !dbg !492
  store i32 %8, ptr %3, align 4, !dbg !489
  call void asm sideeffect "", "~{memory}"() #4, !dbg !493, !srcloc !494
  %9 = load i32, ptr %3, align 4, !dbg !495
  ret i32 %9, !dbg !496
}

; Function Attrs: noinline nounwind optnone
define internal void @seqlock_acquire(ptr noundef %0) #0 !dbg !497 {
  %2 = alloca ptr, align 4
  %3 = alloca i32, align 4
  %4 = alloca i32, align 4
  store ptr %0, ptr %2, align 4
    #dbg_declare(ptr %2, !501, !DIExpression(), !502)
    #dbg_declare(ptr %3, !503, !DIExpression(), !504)
  store i32 0, ptr %3, align 4, !dbg !504
    #dbg_declare(ptr %4, !505, !DIExpression(), !506)
  store i32 0, ptr %4, align 4, !dbg !506
  br label %5, !dbg !507

5:                                                ; preds = %19, %1
  %6 = load ptr, ptr %2, align 4, !dbg !508
  %7 = call i32 @_seqlock_await_even(ptr noundef %6), !dbg !510
  store i32 %7, ptr %3, align 4, !dbg !511
  %8 = load ptr, ptr %2, align 4, !dbg !512
  %9 = getelementptr inbounds %struct.seqlock_s, ptr %8, i32 0, i32 0, !dbg !513
  %10 = load i32, ptr %3, align 4, !dbg !514
  %11 = load i32, ptr %3, align 4, !dbg !515
  %12 = add i32 %11, 1, !dbg !516
  %13 = call i32 @vatomic32_cmpxchg_acq(ptr noundef %9, i32 noundef %10, i32 noundef %12), !dbg !517
  store i32 %13, ptr %4, align 4, !dbg !518
  %14 = load i32, ptr %4, align 4, !dbg !519
  %15 = load i32, ptr %3, align 4, !dbg !521
  %16 = icmp eq i32 %14, %15, !dbg !522
  br i1 %16, label %17, label %18, !dbg !523

17:                                               ; preds = %5
  br label %20, !dbg !524

18:                                               ; preds = %5
  br label %19, !dbg !526

19:                                               ; preds = %18
  br i1 true, label %5, label %20, !dbg !526, !llvm.loop !527

20:                                               ; preds = %19, %17
  call void @vatomic_fence_rel(), !dbg !529
  ret void, !dbg !530
}

; Function Attrs: noinline nounwind optnone
define internal void @vatomic32_write_rlx(ptr noundef %0, i32 noundef %1) #0 !dbg !531 {
  %3 = alloca ptr, align 4
  %4 = alloca i32, align 4
  %5 = alloca i32, align 4
  store ptr %0, ptr %3, align 4
    #dbg_declare(ptr %3, !534, !DIExpression(), !535)
  store i32 %1, ptr %4, align 4
    #dbg_declare(ptr %4, !536, !DIExpression(), !537)
  call void asm sideeffect "", "~{memory}"() #4, !dbg !538, !srcloc !539
  %6 = load ptr, ptr %3, align 4, !dbg !540
  %7 = getelementptr inbounds %struct.vatomic32_s, ptr %6, i32 0, i32 0, !dbg !541
  %8 = load i32, ptr %4, align 4, !dbg !542
  store i32 %8, ptr %5, align 4, !dbg !543
  %9 = load i32, ptr %5, align 4, !dbg !543
  store atomic i32 %9, ptr %7 monotonic, align 4, !dbg !543
  call void asm sideeffect "", "~{memory}"() #4, !dbg !544, !srcloc !545
  ret void, !dbg !546
}

; Function Attrs: noinline nounwind optnone
define internal i32 @_seqlock_await_even(ptr noundef %0) #0 !dbg !547 {
  %2 = alloca ptr, align 4
  %3 = alloca i32, align 4
  store ptr %0, ptr %2, align 4
    #dbg_declare(ptr %2, !550, !DIExpression(), !551)
    #dbg_declare(ptr %3, !552, !DIExpression(), !553)
  %4 = load ptr, ptr %2, align 4, !dbg !554
  %5 = getelementptr inbounds %struct.seqlock_s, ptr %4, i32 0, i32 0, !dbg !555
  %6 = call i32 @vatomic32_read_acq(ptr noundef %5), !dbg !556
  store i32 %6, ptr %3, align 4, !dbg !553
  br label %7, !dbg !557

7:                                                ; preds = %11, %1
  %8 = load i32, ptr %3, align 4, !dbg !558
  %9 = and i32 %8, 1, !dbg !558
  %10 = icmp eq i32 %9, 1, !dbg !558
  br i1 %10, label %11, label %16, !dbg !557

11:                                               ; preds = %7
  %12 = load ptr, ptr %2, align 4, !dbg !559
  %13 = getelementptr inbounds %struct.seqlock_s, ptr %12, i32 0, i32 0, !dbg !561
  %14 = load i32, ptr %3, align 4, !dbg !562
  %15 = call i32 @vatomic32_await_neq_acq(ptr noundef %13, i32 noundef %14), !dbg !563
  store i32 %15, ptr %3, align 4, !dbg !564
  br label %7, !dbg !557, !llvm.loop !565

16:                                               ; preds = %7
  %17 = load i32, ptr %3, align 4, !dbg !567
  %18 = and i32 %17, 1, !dbg !567
  %19 = icmp eq i32 %18, 0, !dbg !567
  br i1 %19, label %20, label %21, !dbg !570

20:                                               ; preds = %16
  br label %22, !dbg !570

21:                                               ; preds = %16
  call void @__assert_fail(ptr noundef @.str.8, ptr noundef @.str.9, i32 noundef 54, ptr noundef @__PRETTY_FUNCTION__._seqlock_await_even) #5, !dbg !567
  unreachable, !dbg !567

22:                                               ; preds = %20
  %23 = load i32, ptr %3, align 4, !dbg !571
  ret i32 %23, !dbg !572
}

; Function Attrs: noinline nounwind optnone
define internal i32 @vatomic32_cmpxchg_acq(ptr noundef %0, i32 noundef %1, i32 noundef %2) #0 !dbg !573 {
  %4 = alloca ptr, align 4
  %5 = alloca i32, align 4
  %6 = alloca i32, align 4
  %7 = alloca i32, align 4
  %8 = alloca i32, align 4
  %9 = alloca i8, align 1
  store ptr %0, ptr %4, align 4
    #dbg_declare(ptr %4, !576, !DIExpression(), !577)
  store i32 %1, ptr %5, align 4
    #dbg_declare(ptr %5, !578, !DIExpression(), !579)
  store i32 %2, ptr %6, align 4
    #dbg_declare(ptr %6, !580, !DIExpression(), !581)
    #dbg_declare(ptr %7, !582, !DIExpression(), !583)
  %10 = load i32, ptr %5, align 4, !dbg !584
  store i32 %10, ptr %7, align 4, !dbg !583
  call void asm sideeffect "", "~{memory}"() #4, !dbg !585, !srcloc !586
  %11 = load ptr, ptr %4, align 4, !dbg !587
  %12 = getelementptr inbounds %struct.vatomic32_s, ptr %11, i32 0, i32 0, !dbg !588
  %13 = load i32, ptr %6, align 4, !dbg !589
  store i32 %13, ptr %8, align 4, !dbg !590
  %14 = load i32, ptr %7, align 4, !dbg !590
  %15 = load i32, ptr %8, align 4, !dbg !590
  %16 = cmpxchg ptr %12, i32 %14, i32 %15 acquire acquire, align 4, !dbg !590
  %17 = extractvalue { i32, i1 } %16, 0, !dbg !590
  %18 = extractvalue { i32, i1 } %16, 1, !dbg !590
  br i1 %18, label %20, label %19, !dbg !590

19:                                               ; preds = %3
  store i32 %17, ptr %7, align 4, !dbg !590
  br label %20, !dbg !590

20:                                               ; preds = %19, %3
  %21 = zext i1 %18 to i8, !dbg !590
  store i8 %21, ptr %9, align 1, !dbg !590
  %22 = load i8, ptr %9, align 1, !dbg !590
  %23 = trunc i8 %22 to i1, !dbg !590
  call void asm sideeffect "", "~{memory}"() #4, !dbg !591, !srcloc !592
  %24 = load i32, ptr %7, align 4, !dbg !593
  ret i32 %24, !dbg !594
}

; Function Attrs: noinline nounwind optnone
define internal void @vatomic_fence_rel() #0 !dbg !595 {
  call void asm sideeffect "", "~{memory}"() #4, !dbg !596, !srcloc !597
  fence release, !dbg !598
  call void asm sideeffect "", "~{memory}"() #4, !dbg !599, !srcloc !600
  ret void, !dbg !601
}

; Function Attrs: noinline nounwind optnone
define internal i32 @vatomic32_read_acq(ptr noundef %0) #0 !dbg !602 {
  %2 = alloca ptr, align 4
  %3 = alloca i32, align 4
  %4 = alloca i32, align 4
  store ptr %0, ptr %2, align 4
    #dbg_declare(ptr %2, !603, !DIExpression(), !604)
  call void asm sideeffect "", "~{memory}"() #4, !dbg !605, !srcloc !606
    #dbg_declare(ptr %3, !607, !DIExpression(), !608)
  %5 = load ptr, ptr %2, align 4, !dbg !609
  %6 = getelementptr inbounds %struct.vatomic32_s, ptr %5, i32 0, i32 0, !dbg !610
  %7 = load atomic i32, ptr %6 acquire, align 4, !dbg !611
  store i32 %7, ptr %4, align 4, !dbg !611
  %8 = load i32, ptr %4, align 4, !dbg !611
  store i32 %8, ptr %3, align 4, !dbg !608
  call void asm sideeffect "", "~{memory}"() #4, !dbg !612, !srcloc !613
  %9 = load i32, ptr %3, align 4, !dbg !614
  ret i32 %9, !dbg !615
}

; Function Attrs: noinline nounwind optnone
define internal i32 @vatomic32_await_neq_acq(ptr noundef %0, i32 noundef %1) #0 !dbg !616 {
  %3 = alloca ptr, align 4
  %4 = alloca i32, align 4
  %5 = alloca i32, align 4
  store ptr %0, ptr %3, align 4
    #dbg_declare(ptr %3, !620, !DIExpression(), !621)
  store i32 %1, ptr %4, align 4
    #dbg_declare(ptr %4, !622, !DIExpression(), !623)
    #dbg_declare(ptr %5, !624, !DIExpression(), !625)
  store i32 0, ptr %5, align 4, !dbg !625
  call void @verification_loop_begin(), !dbg !626
  br label %6, !dbg !626

6:                                                ; preds = %20, %2
  call void @verification_spin_start(), !dbg !628
  %7 = load ptr, ptr %3, align 4, !dbg !628
  %8 = call i32 @vatomic32_read_acq(ptr noundef %7), !dbg !628
  store i32 %8, ptr %5, align 4, !dbg !628
  %9 = load i32, ptr %5, align 4, !dbg !628
  %10 = load i32, ptr %4, align 4, !dbg !628
  %11 = icmp eq i32 %9, %10, !dbg !628
  br i1 %11, label %12, label %13, !dbg !628

12:                                               ; preds = %6
  br label %14, !dbg !628

13:                                               ; preds = %6
  call void @verification_spin_end(i32 noundef 1), !dbg !628
  br label %14, !dbg !628

14:                                               ; preds = %13, %12
  %15 = phi i32 [ 1, %12 ], [ 0, %13 ], !dbg !628
  %16 = icmp ne i32 %15, 0, !dbg !626
  br i1 %16, label %17, label %21, !dbg !626

17:                                               ; preds = %14
  br label %18, !dbg !630

18:                                               ; preds = %17
  br label %19, !dbg !632

19:                                               ; preds = %18
  br label %20, !dbg !634

20:                                               ; preds = %19
  call void @verification_spin_end(i32 noundef 0), !dbg !628
  br label %6, !dbg !628, !llvm.loop !635

21:                                               ; preds = %14
  %22 = load i32, ptr %5, align 4, !dbg !637
  ret i32 %22, !dbg !638
}

; Function Attrs: noinline nounwind optnone
define internal void @seqlock_release(ptr noundef %0) #0 !dbg !639 {
  %2 = alloca ptr, align 4
  %3 = alloca i32, align 4
  store ptr %0, ptr %2, align 4
    #dbg_declare(ptr %2, !640, !DIExpression(), !641)
    #dbg_declare(ptr %3, !642, !DIExpression(), !643)
  %4 = load ptr, ptr %2, align 4, !dbg !644
  %5 = getelementptr inbounds %struct.seqlock_s, ptr %4, i32 0, i32 0, !dbg !645
  %6 = call i32 @vatomic32_read_rlx(ptr noundef %5), !dbg !646
  store i32 %6, ptr %3, align 4, !dbg !643
  %7 = load i32, ptr %3, align 4, !dbg !647
  %8 = and i32 %7, 1, !dbg !647
  %9 = icmp eq i32 %8, 1, !dbg !647
  br i1 %9, label %10, label %11, !dbg !650

10:                                               ; preds = %1
  br label %12, !dbg !650

11:                                               ; preds = %1
  call void @__assert_fail(ptr noundef @.str.10, ptr noundef @.str.9, i32 noundef 118, ptr noundef @__PRETTY_FUNCTION__.seqlock_release) #5, !dbg !647
  unreachable, !dbg !647

12:                                               ; preds = %10
  %13 = load ptr, ptr %2, align 4, !dbg !651
  %14 = getelementptr inbounds %struct.seqlock_s, ptr %13, i32 0, i32 0, !dbg !652
  %15 = load i32, ptr %3, align 4, !dbg !653
  %16 = add i32 %15, 1, !dbg !654
  call void @vatomic32_write_rel(ptr noundef %14, i32 noundef %16), !dbg !655
  ret void, !dbg !656
}

; Function Attrs: noinline nounwind optnone
define internal void @vatomic32_write_rel(ptr noundef %0, i32 noundef %1) #0 !dbg !657 {
  %3 = alloca ptr, align 4
  %4 = alloca i32, align 4
  %5 = alloca i32, align 4
  store ptr %0, ptr %3, align 4
    #dbg_declare(ptr %3, !658, !DIExpression(), !659)
  store i32 %1, ptr %4, align 4
    #dbg_declare(ptr %4, !660, !DIExpression(), !661)
  call void asm sideeffect "", "~{memory}"() #4, !dbg !662, !srcloc !663
  %6 = load ptr, ptr %3, align 4, !dbg !664
  %7 = getelementptr inbounds %struct.vatomic32_s, ptr %6, i32 0, i32 0, !dbg !665
  %8 = load i32, ptr %4, align 4, !dbg !666
  store i32 %8, ptr %5, align 4, !dbg !667
  %9 = load i32, ptr %5, align 4, !dbg !667
  store atomic i32 %9, ptr %7 release, align 4, !dbg !667
  call void asm sideeffect "", "~{memory}"() #4, !dbg !668, !srcloc !669
  ret void, !dbg !670
}

; Function Attrs: noinline nounwind optnone
define internal i32 @seqlock_rbegin(ptr noundef %0) #0 !dbg !671 {
  %2 = alloca ptr, align 4
  store ptr %0, ptr %2, align 4
    #dbg_declare(ptr %2, !672, !DIExpression(), !673)
  %3 = load ptr, ptr %2, align 4, !dbg !674
  %4 = call i32 @_seqlock_await_even(ptr noundef %3), !dbg !675
  ret i32 %4, !dbg !676
}

; Function Attrs: noinline nounwind optnone
define internal zeroext i1 @seqlock_rend(ptr noundef %0, i32 noundef %1) #0 !dbg !677 {
  %3 = alloca ptr, align 4
  %4 = alloca i32, align 4
  store ptr %0, ptr %3, align 4
    #dbg_declare(ptr %3, !680, !DIExpression(), !681)
  store i32 %1, ptr %4, align 4
    #dbg_declare(ptr %4, !682, !DIExpression(), !683)
  %5 = load i32, ptr %4, align 4, !dbg !684
  %6 = and i32 %5, 1, !dbg !684
  %7 = icmp eq i32 %6, 0, !dbg !684
  br i1 %7, label %8, label %9, !dbg !687

8:                                                ; preds = %2
  br label %10, !dbg !687

9:                                                ; preds = %2
  call void @__assert_fail(ptr noundef @.str.11, ptr noundef @.str.9, i32 noundef 156, ptr noundef @__PRETTY_FUNCTION__.seqlock_rend) #5, !dbg !684
  unreachable, !dbg !684

10:                                               ; preds = %8
  call void @vatomic_fence_acq(), !dbg !688
  %11 = load ptr, ptr %3, align 4, !dbg !689
  %12 = getelementptr inbounds %struct.seqlock_s, ptr %11, i32 0, i32 0, !dbg !690
  %13 = call i32 @vatomic32_read_rlx(ptr noundef %12), !dbg !691
  %14 = load i32, ptr %4, align 4, !dbg !692
  %15 = icmp eq i32 %13, %14, !dbg !693
  ret i1 %15, !dbg !694
}

; Function Attrs: noinline nounwind optnone
define internal void @vatomic_fence_acq() #0 !dbg !695 {
  call void asm sideeffect "", "~{memory}"() #4, !dbg !696, !srcloc !697
  fence acquire, !dbg !698
  call void asm sideeffect "", "~{memory}"() #4, !dbg !699, !srcloc !700
  ret void, !dbg !701
}

; Function Attrs: noinline nounwind optnone
define internal void @seqlock_init(ptr noundef %0) #0 !dbg !702 {
  %2 = alloca ptr, align 4
  store ptr %0, ptr %2, align 4
    #dbg_declare(ptr %2, !703, !DIExpression(), !704)
  %3 = load ptr, ptr %2, align 4, !dbg !705
  %4 = getelementptr inbounds %struct.seqlock_s, ptr %3, i32 0, i32 0, !dbg !706
  call void @vatomic32_write_rlx(ptr noundef %4, i32 noundef 0), !dbg !707
  ret void, !dbg !708
}

; Function Attrs: noinline nounwind optnone
define internal void @vatomic32_init(ptr noundef %0, i32 noundef %1) #0 !dbg !709 {
  %3 = alloca ptr, align 4
  %4 = alloca i32, align 4
  store ptr %0, ptr %3, align 4
    #dbg_declare(ptr %3, !710, !DIExpression(), !711)
  store i32 %1, ptr %4, align 4
    #dbg_declare(ptr %4, !712, !DIExpression(), !713)
  %5 = load ptr, ptr %3, align 4, !dbg !714
  %6 = load i32, ptr %4, align 4, !dbg !715
  call void @vatomic32_write(ptr noundef %5, i32 noundef %6), !dbg !716
  ret void, !dbg !717
}

; Function Attrs: noinline nounwind optnone
define internal void @vatomic32_write(ptr noundef %0, i32 noundef %1) #0 !dbg !718 {
  %3 = alloca ptr, align 4
  %4 = alloca i32, align 4
  %5 = alloca i32, align 4
  store ptr %0, ptr %3, align 4
    #dbg_declare(ptr %3, !719, !DIExpression(), !720)
  store i32 %1, ptr %4, align 4
    #dbg_declare(ptr %4, !721, !DIExpression(), !722)
  call void asm sideeffect "", "~{memory}"() #4, !dbg !723, !srcloc !724
  %6 = load ptr, ptr %3, align 4, !dbg !725
  %7 = getelementptr inbounds %struct.vatomic32_s, ptr %6, i32 0, i32 0, !dbg !726
  %8 = load i32, ptr %4, align 4, !dbg !727
  store i32 %8, ptr %5, align 4, !dbg !728
  %9 = load i32, ptr %5, align 4, !dbg !728
  store atomic i32 %9, ptr %7 seq_cst, align 4, !dbg !728
  call void asm sideeffect "", "~{memory}"() #4, !dbg !729, !srcloc !730
  ret void, !dbg !731
}

attributes #0 = { noinline nounwind optnone "frame-pointer"="all" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="generic" "target-features"="+armv7-a,+dsp,+fp64,+vfp2,+vfp2sp,+vfp3d16,+vfp3d16sp,-aes,-d32,-fp-armv8,-fp-armv8d16,-fp-armv8d16sp,-fp-armv8sp,-fp16,-fp16fml,-fullfp16,-neon,-sha2,-thumb-mode,-vfp3,-vfp3sp,-vfp4,-vfp4d16,-vfp4d16sp,-vfp4sp" }
attributes #1 = { nounwind "frame-pointer"="all" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="generic" "target-features"="+armv7-a,+dsp,+fp64,+vfp2,+vfp2sp,+vfp3d16,+vfp3d16sp,-aes,-d32,-fp-armv8,-fp-armv8d16,-fp-armv8d16sp,-fp-armv8sp,-fp16,-fp16fml,-fullfp16,-neon,-sha2,-thumb-mode,-vfp3,-vfp3sp,-vfp4,-vfp4d16,-vfp4d16sp,-vfp4sp" }
attributes #2 = { "frame-pointer"="all" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="generic" "target-features"="+armv7-a,+dsp,+fp64,+vfp2,+vfp2sp,+vfp3d16,+vfp3d16sp,-aes,-d32,-fp-armv8,-fp-armv8d16,-fp-armv8d16sp,-fp-armv8sp,-fp16,-fp16fml,-fullfp16,-neon,-sha2,-thumb-mode,-vfp3,-vfp3sp,-vfp4,-vfp4d16,-vfp4d16sp,-vfp4sp" }
attributes #3 = { cold noreturn nounwind "frame-pointer"="all" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="generic" "target-features"="+armv7-a,+dsp,+fp64,+vfp2,+vfp2sp,+vfp3d16,+vfp3d16sp,-aes,-d32,-fp-armv8,-fp-armv8d16,-fp-armv8d16sp,-fp-armv8sp,-fp16,-fp16fml,-fullfp16,-neon,-sha2,-thumb-mode,-vfp3,-vfp3sp,-vfp4,-vfp4d16,-vfp4d16sp,-vfp4sp" }
attributes #4 = { nounwind }
attributes #5 = { cold noreturn nounwind }

!llvm.dbg.cu = !{!2}
!llvm.module.flags = !{!125, !126, !127, !128, !129, !130, !131}
!llvm.ident = !{!132}

!0 = !DIGlobalVariableExpression(var: !1, expr: !DIExpression())
!1 = distinct !DIGlobalVariable(name: "lock", scope: !2, file: !19, line: 27, type: !110, isLocal: false, isDefinition: true)
!2 = distinct !DICompileUnit(language: DW_LANG_C11, file: !3, producer: "Debian clang version 19.1.7 (3+b1)", isOptimized: false, runtimeVersion: 0, emissionKind: FullDebug, retainedTypes: !4, globals: !16, splitDebugInlining: false, nameTableKind: None)
!3 = !DIFile(filename: "/opt/libvsync/test/spinlock/rec_seqlock.c", directory: "/opt/dat3m", checksumkind: CSK_MD5, checksum: "6171f755bb0ee7e564dff22486154d0b")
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
!16 = !{!17, !24, !29, !35, !40, !42, !47, !0, !49, !51, !53, !59, !64, !69, !74, !80, !85, !90, !95, !100, !105}
!17 = !DIGlobalVariableExpression(var: !18, expr: !DIExpression())
!18 = distinct !DIGlobalVariable(scope: null, file: !19, line: 64, type: !20, isLocal: true, isDefinition: true)
!19 = !DIFile(filename: "libvsync/test/spinlock/rec_seqlock.c", directory: "/opt", checksumkind: CSK_MD5, checksum: "6171f755bb0ee7e564dff22486154d0b")
!20 = !DICompositeType(tag: DW_TAG_array_type, baseType: !21, size: 56, elements: !22)
!21 = !DIBasicType(name: "char", size: 8, encoding: DW_ATE_unsigned_char)
!22 = !{!23}
!23 = !DISubrange(count: 7)
!24 = !DIGlobalVariableExpression(var: !25, expr: !DIExpression())
!25 = distinct !DIGlobalVariable(scope: null, file: !19, line: 64, type: !26, isLocal: true, isDefinition: true)
!26 = !DICompositeType(tag: DW_TAG_array_type, baseType: !21, size: 336, elements: !27)
!27 = !{!28}
!28 = !DISubrange(count: 42)
!29 = !DIGlobalVariableExpression(var: !30, expr: !DIExpression())
!30 = distinct !DIGlobalVariable(scope: null, file: !19, line: 64, type: !31, isLocal: true, isDefinition: true)
!31 = !DICompositeType(tag: DW_TAG_array_type, baseType: !32, size: 208, elements: !33)
!32 = !DIDerivedType(tag: DW_TAG_const_type, baseType: !21)
!33 = !{!34}
!34 = !DISubrange(count: 26)
!35 = !DIGlobalVariableExpression(var: !36, expr: !DIExpression())
!36 = distinct !DIGlobalVariable(scope: null, file: !19, line: 65, type: !37, isLocal: true, isDefinition: true)
!37 = !DICompositeType(tag: DW_TAG_array_type, baseType: !21, size: 104, elements: !38)
!38 = !{!39}
!39 = !DISubrange(count: 13)
!40 = !DIGlobalVariableExpression(var: !41, expr: !DIExpression())
!41 = distinct !DIGlobalVariable(scope: null, file: !19, line: 80, type: !20, isLocal: true, isDefinition: true)
!42 = !DIGlobalVariableExpression(var: !43, expr: !DIExpression())
!43 = distinct !DIGlobalVariable(scope: null, file: !19, line: 80, type: !44, isLocal: true, isDefinition: true)
!44 = !DICompositeType(tag: DW_TAG_array_type, baseType: !32, size: 128, elements: !45)
!45 = !{!46}
!46 = !DISubrange(count: 16)
!47 = !DIGlobalVariableExpression(var: !48, expr: !DIExpression())
!48 = distinct !DIGlobalVariable(scope: null, file: !19, line: 81, type: !20, isLocal: true, isDefinition: true)
!49 = !DIGlobalVariableExpression(var: !50, expr: !DIExpression())
!50 = distinct !DIGlobalVariable(name: "g_cs_x", scope: !2, file: !19, line: 29, type: !6, isLocal: false, isDefinition: true)
!51 = !DIGlobalVariableExpression(var: !52, expr: !DIExpression())
!52 = distinct !DIGlobalVariable(name: "g_cs_y", scope: !2, file: !19, line: 30, type: !6, isLocal: false, isDefinition: true)
!53 = !DIGlobalVariableExpression(var: !54, expr: !DIExpression())
!54 = distinct !DIGlobalVariable(scope: null, file: !55, line: 32, type: !56, isLocal: true, isDefinition: true)
!55 = !DIFile(filename: "libvsync/include/vsync/spinlock/rec_seqlock.h", directory: "/opt", checksumkind: CSK_MD5, checksum: "f2b7ad7d781fc028b3ea687be0e5adcf")
!56 = !DICompositeType(tag: DW_TAG_array_type, baseType: !21, size: 184, elements: !57)
!57 = !{!58}
!58 = !DISubrange(count: 23)
!59 = !DIGlobalVariableExpression(var: !60, expr: !DIExpression())
!60 = distinct !DIGlobalVariable(scope: null, file: !55, line: 32, type: !61, isLocal: true, isDefinition: true)
!61 = !DICompositeType(tag: DW_TAG_array_type, baseType: !21, size: 384, elements: !62)
!62 = !{!63}
!63 = !DISubrange(count: 48)
!64 = !DIGlobalVariableExpression(var: !65, expr: !DIExpression())
!65 = distinct !DIGlobalVariable(scope: null, file: !55, line: 32, type: !66, isLocal: true, isDefinition: true)
!66 = !DICompositeType(tag: DW_TAG_array_type, baseType: !21, size: 408, elements: !67)
!67 = !{!68}
!68 = !DISubrange(count: 51)
!69 = !DIGlobalVariableExpression(var: !70, expr: !DIExpression())
!70 = distinct !DIGlobalVariable(scope: null, file: !55, line: 32, type: !71, isLocal: true, isDefinition: true)
!71 = !DICompositeType(tag: DW_TAG_array_type, baseType: !32, size: 424, elements: !72)
!72 = !{!73}
!73 = !DISubrange(count: 53)
!74 = !DIGlobalVariableExpression(var: !75, expr: !DIExpression())
!75 = distinct !DIGlobalVariable(scope: null, file: !76, line: 54, type: !77, isLocal: true, isDefinition: true)
!76 = !DIFile(filename: "libvsync/include/vsync/spinlock/seqlock.h", directory: "/opt", checksumkind: CSK_MD5, checksum: "e17cc65a7830dd6905be4bcf167f24d7")
!77 = !DICompositeType(tag: DW_TAG_array_type, baseType: !21, size: 168, elements: !78)
!78 = !{!79}
!79 = !DISubrange(count: 21)
!80 = !DIGlobalVariableExpression(var: !81, expr: !DIExpression())
!81 = distinct !DIGlobalVariable(scope: null, file: !76, line: 54, type: !82, isLocal: true, isDefinition: true)
!82 = !DICompositeType(tag: DW_TAG_array_type, baseType: !21, size: 376, elements: !83)
!83 = !{!84}
!84 = !DISubrange(count: 47)
!85 = !DIGlobalVariableExpression(var: !86, expr: !DIExpression())
!86 = distinct !DIGlobalVariable(scope: null, file: !76, line: 54, type: !87, isLocal: true, isDefinition: true)
!87 = !DICompositeType(tag: DW_TAG_array_type, baseType: !32, size: 352, elements: !88)
!88 = !{!89}
!89 = !DISubrange(count: 44)
!90 = !DIGlobalVariableExpression(var: !91, expr: !DIExpression())
!91 = distinct !DIGlobalVariable(scope: null, file: !76, line: 118, type: !92, isLocal: true, isDefinition: true)
!92 = !DICompositeType(tag: DW_TAG_array_type, baseType: !21, size: 216, elements: !93)
!93 = !{!94}
!94 = !DISubrange(count: 27)
!95 = !DIGlobalVariableExpression(var: !96, expr: !DIExpression())
!96 = distinct !DIGlobalVariable(scope: null, file: !76, line: 118, type: !97, isLocal: true, isDefinition: true)
!97 = !DICompositeType(tag: DW_TAG_array_type, baseType: !32, size: 272, elements: !98)
!98 = !{!99}
!99 = !DISubrange(count: 34)
!100 = !DIGlobalVariableExpression(var: !101, expr: !DIExpression())
!101 = distinct !DIGlobalVariable(scope: null, file: !76, line: 156, type: !102, isLocal: true, isDefinition: true)
!102 = !DICompositeType(tag: DW_TAG_array_type, baseType: !21, size: 144, elements: !103)
!103 = !{!104}
!104 = !DISubrange(count: 18)
!105 = !DIGlobalVariableExpression(var: !106, expr: !DIExpression())
!106 = distinct !DIGlobalVariable(scope: null, file: !76, line: 156, type: !107, isLocal: true, isDefinition: true)
!107 = !DICompositeType(tag: DW_TAG_array_type, baseType: !32, size: 368, elements: !108)
!108 = !{!109}
!109 = !DISubrange(count: 46)
!110 = !DIDerivedType(tag: DW_TAG_typedef, name: "rec_seqlock_t", file: !55, line: 32, baseType: !111)
!111 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "rec_seqlock_s", file: !55, line: 32, size: 96, elements: !112)
!112 = !{!113, !123, !124}
!113 = !DIDerivedType(tag: DW_TAG_member, name: "lock", scope: !111, file: !55, line: 32, baseType: !114, size: 32)
!114 = !DIDerivedType(tag: DW_TAG_typedef, name: "seqlock_t", file: !76, line: 33, baseType: !115)
!115 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "seqlock_s", file: !76, line: 30, size: 32, elements: !116)
!116 = !{!117}
!117 = !DIDerivedType(tag: DW_TAG_member, name: "seqcount", scope: !115, file: !76, line: 32, baseType: !118, size: 32, align: 32)
!118 = !DIDerivedType(tag: DW_TAG_typedef, name: "vatomic32_t", file: !119, line: 35, baseType: !120)
!119 = !DIFile(filename: "libvsync/include/vsync/atomic/internal/types.h", directory: "/opt", checksumkind: CSK_MD5, checksum: "4649bfff29481cecec17d9044409fd19")
!120 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "vatomic32_s", file: !119, line: 33, size: 32, align: 32, elements: !121)
!121 = !{!122}
!122 = !DIDerivedType(tag: DW_TAG_member, name: "_v", scope: !120, file: !119, line: 34, baseType: !6, size: 32)
!123 = !DIDerivedType(tag: DW_TAG_member, name: "owner", scope: !111, file: !55, line: 32, baseType: !118, size: 32, align: 32, offset: 32)
!124 = !DIDerivedType(tag: DW_TAG_member, name: "count", scope: !111, file: !55, line: 32, baseType: !6, size: 32, offset: 64)
!125 = !{i32 7, !"Dwarf Version", i32 5}
!126 = !{i32 2, !"Debug Info Version", i32 3}
!127 = !{i32 1, !"wchar_size", i32 4}
!128 = !{i32 1, !"min_enum_size", i32 4}
!129 = !{i32 8, !"PIC Level", i32 2}
!130 = !{i32 7, !"PIE Level", i32 2}
!131 = !{i32 7, !"frame-pointer", i32 2}
!132 = !{!"Debian clang version 19.1.7 (3+b1)"}
!133 = distinct !DISubprogram(name: "post", scope: !134, file: !134, line: 60, type: !135, scopeLine: 61, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !2)
!134 = !DIFile(filename: "libvsync/include/test/boilerplate/reader_writer.h", directory: "/opt", checksumkind: CSK_MD5, checksum: "d7d8f55e1b64cc4a2490f8e77d8a3c50")
!135 = !DISubroutineType(types: !136)
!136 = !{null}
!137 = !DILocation(line: 62, column: 1, scope: !133)
!138 = distinct !DISubprogram(name: "check", scope: !134, file: !134, line: 78, type: !135, scopeLine: 79, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !2)
!139 = !DILocation(line: 80, column: 1, scope: !138)
!140 = distinct !DISubprogram(name: "writer_acquire", scope: !134, file: !134, line: 82, type: !141, scopeLine: 83, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !2, retainedNodes: !143)
!141 = !DISubroutineType(types: !142)
!142 = !{null, !6}
!143 = !{}
!144 = !DILocalVariable(name: "tid", arg: 1, scope: !140, file: !134, line: 82, type: !6)
!145 = !DILocation(line: 82, column: 26, scope: !140)
!146 = !DILocation(line: 84, column: 5, scope: !140)
!147 = !DILocation(line: 84, column: 5, scope: !148)
!148 = distinct !DILexicalBlock(scope: !140, file: !134, line: 84, column: 5)
!149 = !DILocation(line: 84, column: 5, scope: !150)
!150 = distinct !DILexicalBlock(scope: !148, file: !134, line: 84, column: 5)
!151 = !DILocation(line: 84, column: 5, scope: !152)
!152 = distinct !DILexicalBlock(scope: !150, file: !134, line: 84, column: 5)
!153 = !DILocation(line: 85, column: 1, scope: !140)
!154 = distinct !DISubprogram(name: "writer_release", scope: !134, file: !134, line: 87, type: !141, scopeLine: 88, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !2, retainedNodes: !143)
!155 = !DILocalVariable(name: "tid", arg: 1, scope: !154, file: !134, line: 87, type: !6)
!156 = !DILocation(line: 87, column: 26, scope: !154)
!157 = !DILocation(line: 89, column: 5, scope: !154)
!158 = !DILocation(line: 89, column: 5, scope: !159)
!159 = distinct !DILexicalBlock(scope: !154, file: !134, line: 89, column: 5)
!160 = !DILocation(line: 89, column: 5, scope: !161)
!161 = distinct !DILexicalBlock(scope: !159, file: !134, line: 89, column: 5)
!162 = !DILocation(line: 89, column: 5, scope: !163)
!163 = distinct !DILexicalBlock(scope: !161, file: !134, line: 89, column: 5)
!164 = !DILocation(line: 90, column: 1, scope: !154)
!165 = distinct !DISubprogram(name: "reader_acquire", scope: !134, file: !134, line: 92, type: !141, scopeLine: 93, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !2, retainedNodes: !143)
!166 = !DILocalVariable(name: "tid", arg: 1, scope: !165, file: !134, line: 92, type: !6)
!167 = !DILocation(line: 92, column: 26, scope: !165)
!168 = !DILocation(line: 94, column: 5, scope: !165)
!169 = !DILocation(line: 94, column: 5, scope: !170)
!170 = distinct !DILexicalBlock(scope: !165, file: !134, line: 94, column: 5)
!171 = !DILocation(line: 94, column: 5, scope: !172)
!172 = distinct !DILexicalBlock(scope: !170, file: !134, line: 94, column: 5)
!173 = !DILocation(line: 94, column: 5, scope: !174)
!174 = distinct !DILexicalBlock(scope: !172, file: !134, line: 94, column: 5)
!175 = !DILocation(line: 95, column: 1, scope: !165)
!176 = distinct !DISubprogram(name: "reader_release", scope: !134, file: !134, line: 97, type: !141, scopeLine: 98, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !2, retainedNodes: !143)
!177 = !DILocalVariable(name: "tid", arg: 1, scope: !176, file: !134, line: 97, type: !6)
!178 = !DILocation(line: 97, column: 26, scope: !176)
!179 = !DILocation(line: 99, column: 5, scope: !176)
!180 = !DILocation(line: 99, column: 5, scope: !181)
!181 = distinct !DILexicalBlock(scope: !176, file: !134, line: 99, column: 5)
!182 = !DILocation(line: 99, column: 5, scope: !183)
!183 = distinct !DILexicalBlock(scope: !181, file: !134, line: 99, column: 5)
!184 = !DILocation(line: 99, column: 5, scope: !185)
!185 = distinct !DILexicalBlock(scope: !183, file: !134, line: 99, column: 5)
!186 = !DILocation(line: 100, column: 1, scope: !176)
!187 = distinct !DISubprogram(name: "main", scope: !134, file: !134, line: 155, type: !188, scopeLine: 156, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !2, retainedNodes: !143)
!188 = !DISubroutineType(types: !189)
!189 = !{!190}
!190 = !DIBasicType(name: "int", size: 32, encoding: DW_ATE_signed)
!191 = !DILocalVariable(name: "t", scope: !187, file: !134, line: 157, type: !192)
!192 = !DICompositeType(tag: DW_TAG_array_type, baseType: !193, size: 128, elements: !196)
!193 = !DIDerivedType(tag: DW_TAG_typedef, name: "pthread_t", file: !194, line: 27, baseType: !195)
!194 = !DIFile(filename: "/usr/arm-linux-gnueabihf/include/bits/pthreadtypes.h", directory: "", checksumkind: CSK_MD5, checksum: "8e06fe5d0f3f3d4ee6a7a8929dd2b809")
!195 = !DIBasicType(name: "unsigned long", size: 32, encoding: DW_ATE_unsigned)
!196 = !{!197}
!197 = !DISubrange(count: 4)
!198 = !DILocation(line: 157, column: 15, scope: !187)
!199 = !DILocation(line: 164, column: 5, scope: !187)
!200 = !DILocation(line: 166, column: 5, scope: !187)
!201 = !DILocalVariable(name: "i", scope: !202, file: !134, line: 167, type: !13)
!202 = distinct !DILexicalBlock(scope: !187, file: !134, line: 167, column: 5)
!203 = !DILocation(line: 167, column: 21, scope: !202)
!204 = !DILocation(line: 167, column: 10, scope: !202)
!205 = !DILocation(line: 167, column: 28, scope: !206)
!206 = distinct !DILexicalBlock(scope: !202, file: !134, line: 167, column: 5)
!207 = !DILocation(line: 167, column: 30, scope: !206)
!208 = !DILocation(line: 167, column: 5, scope: !202)
!209 = !DILocation(line: 168, column: 33, scope: !210)
!210 = distinct !DILexicalBlock(scope: !206, file: !134, line: 167, column: 47)
!211 = !DILocation(line: 168, column: 31, scope: !210)
!212 = !DILocation(line: 168, column: 56, scope: !210)
!213 = !DILocation(line: 168, column: 48, scope: !210)
!214 = !DILocation(line: 168, column: 15, scope: !210)
!215 = !DILocation(line: 169, column: 5, scope: !210)
!216 = !DILocation(line: 167, column: 43, scope: !206)
!217 = !DILocation(line: 167, column: 5, scope: !206)
!218 = distinct !{!218, !208, !219, !220}
!219 = !DILocation(line: 169, column: 5, scope: !202)
!220 = !{!"llvm.loop.mustprogress"}
!221 = !DILocation(line: 171, column: 5, scope: !187)
!222 = !DILocalVariable(name: "i", scope: !223, file: !134, line: 172, type: !13)
!223 = distinct !DILexicalBlock(scope: !187, file: !134, line: 172, column: 5)
!224 = !DILocation(line: 172, column: 21, scope: !223)
!225 = !DILocation(line: 172, column: 10, scope: !223)
!226 = !DILocation(line: 172, column: 35, scope: !227)
!227 = distinct !DILexicalBlock(scope: !223, file: !134, line: 172, column: 5)
!228 = !DILocation(line: 172, column: 37, scope: !227)
!229 = !DILocation(line: 172, column: 5, scope: !223)
!230 = !DILocation(line: 173, column: 33, scope: !231)
!231 = distinct !DILexicalBlock(scope: !227, file: !134, line: 172, column: 54)
!232 = !DILocation(line: 173, column: 31, scope: !231)
!233 = !DILocation(line: 173, column: 56, scope: !231)
!234 = !DILocation(line: 173, column: 48, scope: !231)
!235 = !DILocation(line: 173, column: 15, scope: !231)
!236 = !DILocation(line: 174, column: 5, scope: !231)
!237 = !DILocation(line: 172, column: 50, scope: !227)
!238 = !DILocation(line: 172, column: 5, scope: !227)
!239 = distinct !{!239, !229, !240, !220}
!240 = !DILocation(line: 174, column: 5, scope: !223)
!241 = !DILocation(line: 176, column: 5, scope: !187)
!242 = !DILocation(line: 178, column: 5, scope: !187)
!243 = !DILocalVariable(name: "i", scope: !244, file: !134, line: 179, type: !13)
!244 = distinct !DILexicalBlock(scope: !187, file: !134, line: 179, column: 5)
!245 = !DILocation(line: 179, column: 21, scope: !244)
!246 = !DILocation(line: 179, column: 10, scope: !244)
!247 = !DILocation(line: 179, column: 28, scope: !248)
!248 = distinct !DILexicalBlock(scope: !244, file: !134, line: 179, column: 5)
!249 = !DILocation(line: 179, column: 30, scope: !248)
!250 = !DILocation(line: 179, column: 5, scope: !244)
!251 = !DILocation(line: 180, column: 30, scope: !252)
!252 = distinct !DILexicalBlock(scope: !248, file: !134, line: 179, column: 47)
!253 = !DILocation(line: 180, column: 28, scope: !252)
!254 = !DILocation(line: 180, column: 15, scope: !252)
!255 = !DILocation(line: 181, column: 5, scope: !252)
!256 = !DILocation(line: 179, column: 43, scope: !248)
!257 = !DILocation(line: 179, column: 5, scope: !248)
!258 = distinct !{!258, !250, !259, !220}
!259 = !DILocation(line: 181, column: 5, scope: !244)
!260 = !DILocation(line: 188, column: 5, scope: !187)
!261 = !DILocation(line: 189, column: 5, scope: !187)
!262 = !DILocation(line: 191, column: 5, scope: !187)
!263 = distinct !DISubprogram(name: "init", scope: !19, file: !19, line: 70, type: !135, scopeLine: 71, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !2)
!264 = !DILocation(line: 72, column: 5, scope: !263)
!265 = !DILocation(line: 73, column: 1, scope: !263)
!266 = distinct !DISubprogram(name: "verification_loop_bound", scope: !267, file: !267, line: 79, type: !141, scopeLine: 80, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2, retainedNodes: !143)
!267 = !DIFile(filename: "libvsync/include/vsync/common/verify.h", directory: "/opt", checksumkind: CSK_MD5, checksum: "692d84b0ec631f75349f61ab8937035c")
!268 = !DILocalVariable(name: "bound", arg: 1, scope: !266, file: !267, line: 79, type: !6)
!269 = !DILocation(line: 79, column: 35, scope: !266)
!270 = !DILocation(line: 81, column: 27, scope: !266)
!271 = !DILocation(line: 81, column: 5, scope: !266)
!272 = !DILocation(line: 82, column: 1, scope: !266)
!273 = distinct !DISubprogram(name: "writer", scope: !134, file: !134, line: 134, type: !274, scopeLine: 135, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2, retainedNodes: !143)
!274 = !DISubroutineType(types: !275)
!275 = !{!5, !5}
!276 = !DILocalVariable(name: "arg", arg: 1, scope: !273, file: !134, line: 134, type: !5)
!277 = !DILocation(line: 134, column: 14, scope: !273)
!278 = !DILocalVariable(name: "tid", scope: !273, file: !134, line: 136, type: !6)
!279 = !DILocation(line: 136, column: 15, scope: !273)
!280 = !DILocation(line: 136, column: 44, scope: !273)
!281 = !DILocation(line: 136, column: 32, scope: !273)
!282 = !DILocation(line: 137, column: 20, scope: !273)
!283 = !DILocation(line: 137, column: 5, scope: !273)
!284 = !DILocation(line: 138, column: 15, scope: !273)
!285 = !DILocation(line: 138, column: 5, scope: !273)
!286 = !DILocation(line: 139, column: 20, scope: !273)
!287 = !DILocation(line: 139, column: 5, scope: !273)
!288 = !DILocation(line: 140, column: 5, scope: !273)
!289 = distinct !DISubprogram(name: "reader", scope: !134, file: !134, line: 144, type: !274, scopeLine: 145, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2, retainedNodes: !143)
!290 = !DILocalVariable(name: "arg", arg: 1, scope: !289, file: !134, line: 144, type: !5)
!291 = !DILocation(line: 144, column: 14, scope: !289)
!292 = !DILocalVariable(name: "tid", scope: !289, file: !134, line: 146, type: !6)
!293 = !DILocation(line: 146, column: 15, scope: !289)
!294 = !DILocation(line: 146, column: 44, scope: !289)
!295 = !DILocation(line: 146, column: 32, scope: !289)
!296 = !DILocation(line: 147, column: 20, scope: !289)
!297 = !DILocation(line: 147, column: 5, scope: !289)
!298 = !DILocation(line: 148, column: 15, scope: !289)
!299 = !DILocation(line: 148, column: 5, scope: !289)
!300 = !DILocation(line: 149, column: 20, scope: !289)
!301 = !DILocation(line: 149, column: 5, scope: !289)
!302 = !DILocation(line: 151, column: 5, scope: !289)
!303 = distinct !DISubprogram(name: "fini", scope: !19, file: !19, line: 76, type: !135, scopeLine: 77, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !2, retainedNodes: !143)
!304 = !DILocalVariable(name: "x", scope: !303, file: !19, line: 78, type: !6)
!305 = !DILocation(line: 78, column: 15, scope: !303)
!306 = !DILocation(line: 78, column: 19, scope: !303)
!307 = !DILocalVariable(name: "y", scope: !303, file: !19, line: 79, type: !6)
!308 = !DILocation(line: 79, column: 15, scope: !303)
!309 = !DILocation(line: 79, column: 19, scope: !303)
!310 = !DILocation(line: 80, column: 5, scope: !311)
!311 = distinct !DILexicalBlock(scope: !312, file: !19, line: 80, column: 5)
!312 = distinct !DILexicalBlock(scope: !303, file: !19, line: 80, column: 5)
!313 = !DILocation(line: 80, column: 5, scope: !312)
!314 = !DILocation(line: 81, column: 5, scope: !315)
!315 = distinct !DILexicalBlock(scope: !316, file: !19, line: 81, column: 5)
!316 = distinct !DILexicalBlock(scope: !303, file: !19, line: 81, column: 5)
!317 = !DILocation(line: 81, column: 5, scope: !316)
!318 = !DILocation(line: 82, column: 5, scope: !303)
!319 = !DILocation(line: 82, column: 5, scope: !320)
!320 = distinct !DILexicalBlock(scope: !303, file: !19, line: 82, column: 5)
!321 = !DILocation(line: 82, column: 5, scope: !322)
!322 = distinct !DILexicalBlock(scope: !320, file: !19, line: 82, column: 5)
!323 = !DILocation(line: 82, column: 5, scope: !324)
!324 = distinct !DILexicalBlock(scope: !322, file: !19, line: 82, column: 5)
!325 = !DILocation(line: 82, column: 5, scope: !326)
!326 = distinct !DILexicalBlock(scope: !324, file: !19, line: 82, column: 5)
!327 = !DILocation(line: 83, column: 1, scope: !303)
!328 = distinct !DISubprogram(name: "writer_cs", scope: !19, file: !19, line: 33, type: !141, scopeLine: 34, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !2, retainedNodes: !143)
!329 = !DILocalVariable(name: "tid", arg: 1, scope: !328, file: !19, line: 33, type: !6)
!330 = !DILocation(line: 33, column: 21, scope: !328)
!331 = !DILocalVariable(name: "i", scope: !328, file: !19, line: 35, type: !332)
!332 = !DIDerivedType(tag: DW_TAG_typedef, name: "vsize_t", file: !7, line: 43, baseType: !333)
!333 = !DIDerivedType(tag: DW_TAG_typedef, name: "size_t", file: !334, line: 18, baseType: !12)
!334 = !DIFile(filename: "/usr/lib/llvm-19/lib/clang/19/include/__stddef_size_t.h", directory: "", checksumkind: CSK_MD5, checksum: "2c44e821a2b1951cde2eb0fb2e656867")
!335 = !DILocation(line: 35, column: 13, scope: !328)
!336 = !DILocation(line: 37, column: 5, scope: !328)
!337 = !DILocation(line: 38, column: 12, scope: !338)
!338 = distinct !DILexicalBlock(scope: !328, file: !19, line: 38, column: 5)
!339 = !DILocation(line: 38, column: 10, scope: !338)
!340 = !DILocation(line: 38, column: 17, scope: !341)
!341 = distinct !DILexicalBlock(scope: !338, file: !19, line: 38, column: 5)
!342 = !DILocation(line: 38, column: 19, scope: !341)
!343 = !DILocation(line: 38, column: 5, scope: !338)
!344 = !DILocation(line: 39, column: 36, scope: !345)
!345 = distinct !DILexicalBlock(scope: !341, file: !19, line: 38, column: 41)
!346 = !DILocation(line: 39, column: 9, scope: !345)
!347 = !DILocation(line: 40, column: 5, scope: !345)
!348 = !DILocation(line: 38, column: 37, scope: !341)
!349 = !DILocation(line: 38, column: 5, scope: !341)
!350 = distinct !{!350, !343, !351, !220}
!351 = !DILocation(line: 40, column: 5, scope: !338)
!352 = !DILocation(line: 41, column: 11, scope: !328)
!353 = !DILocation(line: 42, column: 11, scope: !328)
!354 = !DILocation(line: 44, column: 5, scope: !328)
!355 = !DILocation(line: 45, column: 12, scope: !356)
!356 = distinct !DILexicalBlock(scope: !328, file: !19, line: 45, column: 5)
!357 = !DILocation(line: 45, column: 10, scope: !356)
!358 = !DILocation(line: 45, column: 17, scope: !359)
!359 = distinct !DILexicalBlock(scope: !356, file: !19, line: 45, column: 5)
!360 = !DILocation(line: 45, column: 19, scope: !359)
!361 = !DILocation(line: 45, column: 5, scope: !356)
!362 = !DILocation(line: 46, column: 9, scope: !363)
!363 = distinct !DILexicalBlock(scope: !359, file: !19, line: 45, column: 41)
!364 = !DILocation(line: 47, column: 5, scope: !363)
!365 = !DILocation(line: 45, column: 37, scope: !359)
!366 = !DILocation(line: 45, column: 5, scope: !359)
!367 = distinct !{!367, !361, !368, !220}
!368 = !DILocation(line: 47, column: 5, scope: !356)
!369 = !DILocation(line: 48, column: 1, scope: !328)
!370 = distinct !DISubprogram(name: "rec_seqlock_acquire", scope: !55, file: !55, line: 32, type: !371, scopeLine: 32, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2, retainedNodes: !143)
!371 = !DISubroutineType(types: !372)
!372 = !{null, !373, !6}
!373 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !110, size: 32)
!374 = !DILocalVariable(name: "l", arg: 1, scope: !370, file: !55, line: 32, type: !373)
!375 = !DILocation(line: 32, column: 1, scope: !370)
!376 = !DILocalVariable(name: "id", arg: 2, scope: !370, file: !55, line: 32, type: !6)
!377 = !DILocation(line: 32, column: 1, scope: !378)
!378 = distinct !DILexicalBlock(scope: !379, file: !55, line: 32, column: 1)
!379 = distinct !DILexicalBlock(scope: !370, file: !55, line: 32, column: 1)
!380 = !DILocation(line: 32, column: 1, scope: !379)
!381 = !DILocation(line: 32, column: 1, scope: !382)
!382 = distinct !DILexicalBlock(scope: !370, file: !55, line: 32, column: 1)
!383 = !DILocation(line: 32, column: 1, scope: !384)
!384 = distinct !DILexicalBlock(scope: !382, file: !55, line: 32, column: 1)
!385 = distinct !DISubprogram(name: "rec_seqlock_release", scope: !55, file: !55, line: 32, type: !386, scopeLine: 32, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2, retainedNodes: !143)
!386 = !DISubroutineType(types: !387)
!387 = !{null, !373}
!388 = !DILocalVariable(name: "l", arg: 1, scope: !385, file: !55, line: 32, type: !373)
!389 = !DILocation(line: 32, column: 1, scope: !385)
!390 = !DILocation(line: 32, column: 1, scope: !391)
!391 = distinct !DILexicalBlock(scope: !385, file: !55, line: 32, column: 1)
!392 = !DILocation(line: 32, column: 1, scope: !393)
!393 = distinct !DILexicalBlock(scope: !391, file: !55, line: 32, column: 1)
!394 = !DILocation(line: 32, column: 1, scope: !395)
!395 = distinct !DILexicalBlock(scope: !391, file: !55, line: 32, column: 1)
!396 = distinct !DISubprogram(name: "reader_cs", scope: !19, file: !19, line: 51, type: !141, scopeLine: 52, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !2, retainedNodes: !143)
!397 = !DILocalVariable(name: "tid", arg: 1, scope: !396, file: !19, line: 51, type: !6)
!398 = !DILocation(line: 51, column: 21, scope: !396)
!399 = !DILocalVariable(name: "a", scope: !396, file: !19, line: 53, type: !6)
!400 = !DILocation(line: 53, column: 15, scope: !396)
!401 = !DILocalVariable(name: "b", scope: !396, file: !19, line: 54, type: !6)
!402 = !DILocation(line: 54, column: 15, scope: !396)
!403 = !DILocalVariable(name: "s", scope: !396, file: !19, line: 55, type: !404)
!404 = !DIDerivedType(tag: DW_TAG_typedef, name: "seqvalue_t", file: !76, line: 28, baseType: !6)
!405 = !DILocation(line: 55, column: 16, scope: !396)
!406 = !DILocation(line: 57, column: 5, scope: !396)
!407 = !DILocalVariable(name: "__tmp", scope: !408, file: !19, line: 57, type: !409)
!408 = distinct !DILexicalBlock(scope: !396, file: !19, line: 57, column: 5)
!409 = !DIDerivedType(tag: DW_TAG_typedef, name: "vbool_t", file: !7, line: 44, baseType: !410)
!410 = !DIBasicType(name: "_Bool", size: 8, encoding: DW_ATE_boolean)
!411 = !DILocation(line: 57, column: 5, scope: !408)
!412 = !DILocation(line: 57, column: 5, scope: !413)
!413 = distinct !DILexicalBlock(scope: !414, file: !19, line: 57, column: 5)
!414 = distinct !DILexicalBlock(scope: !408, file: !19, line: 57, column: 5)
!415 = !DILocation(line: 58, column: 13, scope: !416)
!416 = distinct !DILexicalBlock(scope: !414, file: !19, line: 57, column: 14)
!417 = !DILocation(line: 58, column: 11, scope: !416)
!418 = !DILocation(line: 59, column: 13, scope: !416)
!419 = !DILocation(line: 59, column: 11, scope: !416)
!420 = !DILocation(line: 60, column: 13, scope: !416)
!421 = !DILocation(line: 60, column: 11, scope: !416)
!422 = !DILocation(line: 62, column: 5, scope: !414)
!423 = !DILocation(line: 62, column: 5, scope: !408)
!424 = distinct !{!424, !411, !423, !220}
!425 = !DILocation(line: 64, column: 5, scope: !426)
!426 = distinct !DILexicalBlock(scope: !427, file: !19, line: 64, column: 5)
!427 = distinct !DILexicalBlock(scope: !396, file: !19, line: 64, column: 5)
!428 = !DILocation(line: 64, column: 5, scope: !427)
!429 = !DILocation(line: 65, column: 5, scope: !430)
!430 = distinct !DILexicalBlock(scope: !431, file: !19, line: 65, column: 5)
!431 = distinct !DILexicalBlock(scope: !396, file: !19, line: 65, column: 5)
!432 = !DILocation(line: 65, column: 5, scope: !431)
!433 = !DILocation(line: 66, column: 5, scope: !396)
!434 = !DILocation(line: 66, column: 5, scope: !435)
!435 = distinct !DILexicalBlock(scope: !396, file: !19, line: 66, column: 5)
!436 = !DILocation(line: 66, column: 5, scope: !437)
!437 = distinct !DILexicalBlock(scope: !435, file: !19, line: 66, column: 5)
!438 = !DILocation(line: 66, column: 5, scope: !439)
!439 = distinct !DILexicalBlock(scope: !437, file: !19, line: 66, column: 5)
!440 = !DILocation(line: 66, column: 5, scope: !441)
!441 = distinct !DILexicalBlock(scope: !439, file: !19, line: 66, column: 5)
!442 = !DILocation(line: 66, column: 5, scope: !443)
!443 = distinct !DILexicalBlock(scope: !441, file: !19, line: 66, column: 5)
!444 = !DILocation(line: 67, column: 1, scope: !396)
!445 = distinct !DISubprogram(name: "verification_loop_begin", scope: !267, file: !267, line: 28, type: !135, scopeLine: 29, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2)
!446 = !DILocation(line: 31, column: 1, scope: !445)
!447 = distinct !DISubprogram(name: "verification_spin_start", scope: !267, file: !267, line: 33, type: !135, scopeLine: 34, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2)
!448 = !DILocation(line: 36, column: 1, scope: !447)
!449 = distinct !DISubprogram(name: "rec_seqlock_rbegin", scope: !55, file: !55, line: 78, type: !450, scopeLine: 79, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2, retainedNodes: !143)
!450 = !DISubroutineType(types: !451)
!451 = !{!404, !373}
!452 = !DILocalVariable(name: "l", arg: 1, scope: !449, file: !55, line: 78, type: !373)
!453 = !DILocation(line: 78, column: 35, scope: !449)
!454 = !DILocation(line: 80, column: 28, scope: !449)
!455 = !DILocation(line: 80, column: 31, scope: !449)
!456 = !DILocation(line: 80, column: 12, scope: !449)
!457 = !DILocation(line: 80, column: 5, scope: !449)
!458 = distinct !DISubprogram(name: "rec_seqlock_rend", scope: !55, file: !55, line: 98, type: !459, scopeLine: 99, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2, retainedNodes: !143)
!459 = !DISubroutineType(types: !460)
!460 = !{!409, !373, !404}
!461 = !DILocalVariable(name: "l", arg: 1, scope: !458, file: !55, line: 98, type: !373)
!462 = !DILocation(line: 98, column: 33, scope: !458)
!463 = !DILocalVariable(name: "sv", arg: 2, scope: !458, file: !55, line: 98, type: !404)
!464 = !DILocation(line: 98, column: 47, scope: !458)
!465 = !DILocation(line: 100, column: 26, scope: !458)
!466 = !DILocation(line: 100, column: 29, scope: !458)
!467 = !DILocation(line: 100, column: 35, scope: !458)
!468 = !DILocation(line: 100, column: 12, scope: !458)
!469 = !DILocation(line: 100, column: 5, scope: !458)
!470 = distinct !DISubprogram(name: "verification_spin_end", scope: !267, file: !267, line: 38, type: !471, scopeLine: 39, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2, retainedNodes: !143)
!471 = !DISubroutineType(types: !472)
!472 = !{null, !190}
!473 = !DILocalVariable(name: "v", arg: 1, scope: !470, file: !267, line: 38, type: !190)
!474 = !DILocation(line: 38, column: 27, scope: !470)
!475 = !DILocation(line: 41, column: 1, scope: !470)
!476 = distinct !DISubprogram(name: "rec_seqlock_init", scope: !55, file: !55, line: 32, type: !386, scopeLine: 32, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2, retainedNodes: !143)
!477 = !DILocalVariable(name: "l", arg: 1, scope: !476, file: !55, line: 32, type: !373)
!478 = !DILocation(line: 32, column: 1, scope: !476)
!479 = distinct !DISubprogram(name: "vatomic32_read_rlx", scope: !480, file: !480, line: 201, type: !481, scopeLine: 202, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2, retainedNodes: !143)
!480 = !DIFile(filename: "libvsync/include/vsync/atomic/internal/builtins.h", directory: "/opt", checksumkind: CSK_MD5, checksum: "e869ed6c255b7830945962ef2e0d4533")
!481 = !DISubroutineType(types: !482)
!482 = !{!6, !483}
!483 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !118, size: 32)
!484 = !DILocalVariable(name: "a", arg: 1, scope: !479, file: !480, line: 201, type: !483)
!485 = !DILocation(line: 201, column: 33, scope: !479)
!486 = !DILocation(line: 203, column: 5, scope: !479)
!487 = !{i64 2147941475}
!488 = !DILocalVariable(name: "tmp", scope: !479, file: !480, line: 204, type: !6)
!489 = !DILocation(line: 204, column: 15, scope: !479)
!490 = !DILocation(line: 205, column: 10, scope: !479)
!491 = !DILocation(line: 205, column: 13, scope: !479)
!492 = !DILocation(line: 204, column: 32, scope: !479)
!493 = !DILocation(line: 206, column: 5, scope: !479)
!494 = !{i64 2147941521}
!495 = !DILocation(line: 207, column: 12, scope: !479)
!496 = !DILocation(line: 207, column: 5, scope: !479)
!497 = distinct !DISubprogram(name: "seqlock_acquire", scope: !76, file: !76, line: 81, type: !498, scopeLine: 82, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2, retainedNodes: !143)
!498 = !DISubroutineType(types: !499)
!499 = !{null, !500}
!500 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !114, size: 32)
!501 = !DILocalVariable(name: "seq", arg: 1, scope: !497, file: !76, line: 81, type: !500)
!502 = !DILocation(line: 81, column: 28, scope: !497)
!503 = !DILocalVariable(name: "count", scope: !497, file: !76, line: 83, type: !404)
!504 = !DILocation(line: 83, column: 16, scope: !497)
!505 = !DILocalVariable(name: "o_count", scope: !497, file: !76, line: 84, type: !404)
!506 = !DILocation(line: 84, column: 16, scope: !497)
!507 = !DILocation(line: 86, column: 5, scope: !497)
!508 = !DILocation(line: 88, column: 37, scope: !509)
!509 = distinct !DILexicalBlock(scope: !497, file: !76, line: 86, column: 8)
!510 = !DILocation(line: 88, column: 17, scope: !509)
!511 = !DILocation(line: 88, column: 15, scope: !509)
!512 = !DILocation(line: 91, column: 42, scope: !509)
!513 = !DILocation(line: 91, column: 47, scope: !509)
!514 = !DILocation(line: 91, column: 57, scope: !509)
!515 = !DILocation(line: 91, column: 64, scope: !509)
!516 = !DILocation(line: 91, column: 70, scope: !509)
!517 = !DILocation(line: 91, column: 19, scope: !509)
!518 = !DILocation(line: 91, column: 17, scope: !509)
!519 = !DILocation(line: 94, column: 13, scope: !520)
!520 = distinct !DILexicalBlock(scope: !509, file: !76, line: 94, column: 13)
!521 = !DILocation(line: 94, column: 24, scope: !520)
!522 = !DILocation(line: 94, column: 21, scope: !520)
!523 = !DILocation(line: 94, column: 13, scope: !509)
!524 = !DILocation(line: 95, column: 13, scope: !525)
!525 = distinct !DILexicalBlock(scope: !520, file: !76, line: 94, column: 31)
!526 = !DILocation(line: 97, column: 5, scope: !509)
!527 = distinct !{!527, !507, !528}
!528 = !DILocation(line: 97, column: 18, scope: !497)
!529 = !DILocation(line: 99, column: 5, scope: !497)
!530 = !DILocation(line: 100, column: 1, scope: !497)
!531 = distinct !DISubprogram(name: "vatomic32_write_rlx", scope: !480, file: !480, line: 459, type: !532, scopeLine: 460, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2, retainedNodes: !143)
!532 = !DISubroutineType(types: !533)
!533 = !{null, !483, !6}
!534 = !DILocalVariable(name: "a", arg: 1, scope: !531, file: !480, line: 459, type: !483)
!535 = !DILocation(line: 459, column: 34, scope: !531)
!536 = !DILocalVariable(name: "v", arg: 2, scope: !531, file: !480, line: 459, type: !6)
!537 = !DILocation(line: 459, column: 47, scope: !531)
!538 = !DILocation(line: 461, column: 5, scope: !531)
!539 = !{i64 2147942987}
!540 = !DILocation(line: 462, column: 23, scope: !531)
!541 = !DILocation(line: 462, column: 26, scope: !531)
!542 = !DILocation(line: 462, column: 30, scope: !531)
!543 = !DILocation(line: 462, column: 5, scope: !531)
!544 = !DILocation(line: 463, column: 5, scope: !531)
!545 = !{i64 2147943033}
!546 = !DILocation(line: 464, column: 1, scope: !531)
!547 = distinct !DISubprogram(name: "_seqlock_await_even", scope: !76, file: !76, line: 48, type: !548, scopeLine: 49, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2, retainedNodes: !143)
!548 = !DISubroutineType(types: !549)
!549 = !{!404, !500}
!550 = !DILocalVariable(name: "seq", arg: 1, scope: !547, file: !76, line: 48, type: !500)
!551 = !DILocation(line: 48, column: 32, scope: !547)
!552 = !DILocalVariable(name: "count", scope: !547, file: !76, line: 50, type: !404)
!553 = !DILocation(line: 50, column: 16, scope: !547)
!554 = !DILocation(line: 50, column: 44, scope: !547)
!555 = !DILocation(line: 50, column: 49, scope: !547)
!556 = !DILocation(line: 50, column: 24, scope: !547)
!557 = !DILocation(line: 51, column: 5, scope: !547)
!558 = !DILocation(line: 51, column: 12, scope: !547)
!559 = !DILocation(line: 52, column: 42, scope: !560)
!560 = distinct !DILexicalBlock(scope: !547, file: !76, line: 51, column: 28)
!561 = !DILocation(line: 52, column: 47, scope: !560)
!562 = !DILocation(line: 52, column: 57, scope: !560)
!563 = !DILocation(line: 52, column: 17, scope: !560)
!564 = !DILocation(line: 52, column: 15, scope: !560)
!565 = distinct !{!565, !557, !566, !220}
!566 = !DILocation(line: 53, column: 5, scope: !547)
!567 = !DILocation(line: 54, column: 5, scope: !568)
!568 = distinct !DILexicalBlock(scope: !569, file: !76, line: 54, column: 5)
!569 = distinct !DILexicalBlock(scope: !547, file: !76, line: 54, column: 5)
!570 = !DILocation(line: 54, column: 5, scope: !569)
!571 = !DILocation(line: 55, column: 12, scope: !547)
!572 = !DILocation(line: 55, column: 5, scope: !547)
!573 = distinct !DISubprogram(name: "vatomic32_cmpxchg_acq", scope: !480, file: !480, line: 1110, type: !574, scopeLine: 1111, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2, retainedNodes: !143)
!574 = !DISubroutineType(types: !575)
!575 = !{!6, !483, !6, !6}
!576 = !DILocalVariable(name: "a", arg: 1, scope: !573, file: !480, line: 1110, type: !483)
!577 = !DILocation(line: 1110, column: 36, scope: !573)
!578 = !DILocalVariable(name: "e", arg: 2, scope: !573, file: !480, line: 1110, type: !6)
!579 = !DILocation(line: 1110, column: 49, scope: !573)
!580 = !DILocalVariable(name: "v", arg: 3, scope: !573, file: !480, line: 1110, type: !6)
!581 = !DILocation(line: 1110, column: 62, scope: !573)
!582 = !DILocalVariable(name: "exp", scope: !573, file: !480, line: 1112, type: !6)
!583 = !DILocation(line: 1112, column: 15, scope: !573)
!584 = !DILocation(line: 1112, column: 32, scope: !573)
!585 = !DILocation(line: 1113, column: 5, scope: !573)
!586 = !{i64 2147946671}
!587 = !DILocation(line: 1114, column: 34, scope: !573)
!588 = !DILocation(line: 1114, column: 37, scope: !573)
!589 = !DILocation(line: 1114, column: 58, scope: !573)
!590 = !DILocation(line: 1114, column: 5, scope: !573)
!591 = !DILocation(line: 1117, column: 5, scope: !573)
!592 = !{i64 2147946725}
!593 = !DILocation(line: 1118, column: 12, scope: !573)
!594 = !DILocation(line: 1118, column: 5, scope: !573)
!595 = distinct !DISubprogram(name: "vatomic_fence_rel", scope: !480, file: !480, line: 49, type: !135, scopeLine: 50, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2)
!596 = !DILocation(line: 51, column: 5, scope: !595)
!597 = !{i64 2147940711}
!598 = !DILocation(line: 53, column: 5, scope: !595)
!599 = !DILocation(line: 55, column: 5, scope: !595)
!600 = !{i64 2147940757}
!601 = !DILocation(line: 56, column: 1, scope: !595)
!602 = distinct !DISubprogram(name: "vatomic32_read_acq", scope: !480, file: !480, line: 186, type: !481, scopeLine: 187, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2, retainedNodes: !143)
!603 = !DILocalVariable(name: "a", arg: 1, scope: !602, file: !480, line: 186, type: !483)
!604 = !DILocation(line: 186, column: 33, scope: !602)
!605 = !DILocation(line: 188, column: 5, scope: !602)
!606 = !{i64 2147941391}
!607 = !DILocalVariable(name: "tmp", scope: !602, file: !480, line: 189, type: !6)
!608 = !DILocation(line: 189, column: 15, scope: !602)
!609 = !DILocation(line: 190, column: 10, scope: !602)
!610 = !DILocation(line: 190, column: 13, scope: !602)
!611 = !DILocation(line: 189, column: 32, scope: !602)
!612 = !DILocation(line: 191, column: 5, scope: !602)
!613 = !{i64 2147941437}
!614 = !DILocation(line: 192, column: 12, scope: !602)
!615 = !DILocation(line: 192, column: 5, scope: !602)
!616 = distinct !DISubprogram(name: "vatomic32_await_neq_acq", scope: !617, file: !617, line: 4253, type: !618, scopeLine: 4254, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2, retainedNodes: !143)
!617 = !DIFile(filename: "libvsync/include/vsync/atomic/internal/fallback.h", directory: "/opt", checksumkind: CSK_MD5, checksum: "c23435a61c20c52067ad3a797590fbbd")
!618 = !DISubroutineType(types: !619)
!619 = !{!6, !483, !6}
!620 = !DILocalVariable(name: "a", arg: 1, scope: !616, file: !617, line: 4253, type: !483)
!621 = !DILocation(line: 4253, column: 38, scope: !616)
!622 = !DILocalVariable(name: "c", arg: 2, scope: !616, file: !617, line: 4253, type: !6)
!623 = !DILocation(line: 4253, column: 51, scope: !616)
!624 = !DILocalVariable(name: "cur", scope: !616, file: !617, line: 4255, type: !6)
!625 = !DILocation(line: 4255, column: 15, scope: !616)
!626 = !DILocation(line: 4256, column: 5, scope: !627)
!627 = distinct !DILexicalBlock(scope: !616, file: !617, line: 4256, column: 5)
!628 = !DILocation(line: 4256, column: 5, scope: !629)
!629 = distinct !DILexicalBlock(scope: !627, file: !617, line: 4256, column: 5)
!630 = !DILocation(line: 4257, column: 9, scope: !631)
!631 = distinct !DILexicalBlock(scope: !629, file: !617, line: 4256, column: 59)
!632 = !DILocation(line: 4257, column: 9, scope: !633)
!633 = distinct !DILexicalBlock(scope: !631, file: !617, line: 4257, column: 9)
!634 = !DILocation(line: 4258, column: 5, scope: !631)
!635 = distinct !{!635, !626, !636, !220}
!636 = !DILocation(line: 4258, column: 5, scope: !627)
!637 = !DILocation(line: 4259, column: 12, scope: !616)
!638 = !DILocation(line: 4259, column: 5, scope: !616)
!639 = distinct !DISubprogram(name: "seqlock_release", scope: !76, file: !76, line: 113, type: !498, scopeLine: 114, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2, retainedNodes: !143)
!640 = !DILocalVariable(name: "seq", arg: 1, scope: !639, file: !76, line: 113, type: !500)
!641 = !DILocation(line: 113, column: 28, scope: !639)
!642 = !DILocalVariable(name: "cur_val", scope: !639, file: !76, line: 117, type: !404)
!643 = !DILocation(line: 117, column: 16, scope: !639)
!644 = !DILocation(line: 117, column: 46, scope: !639)
!645 = !DILocation(line: 117, column: 51, scope: !639)
!646 = !DILocation(line: 117, column: 26, scope: !639)
!647 = !DILocation(line: 118, column: 5, scope: !648)
!648 = distinct !DILexicalBlock(scope: !649, file: !76, line: 118, column: 5)
!649 = distinct !DILexicalBlock(scope: !639, file: !76, line: 118, column: 5)
!650 = !DILocation(line: 118, column: 5, scope: !649)
!651 = !DILocation(line: 119, column: 26, scope: !639)
!652 = !DILocation(line: 119, column: 31, scope: !639)
!653 = !DILocation(line: 119, column: 41, scope: !639)
!654 = !DILocation(line: 119, column: 49, scope: !639)
!655 = !DILocation(line: 119, column: 5, scope: !639)
!656 = !DILocation(line: 122, column: 1, scope: !639)
!657 = distinct !DISubprogram(name: "vatomic32_write_rel", scope: !480, file: !480, line: 446, type: !532, scopeLine: 447, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2, retainedNodes: !143)
!658 = !DILocalVariable(name: "a", arg: 1, scope: !657, file: !480, line: 446, type: !483)
!659 = !DILocation(line: 446, column: 34, scope: !657)
!660 = !DILocalVariable(name: "v", arg: 2, scope: !657, file: !480, line: 446, type: !6)
!661 = !DILocation(line: 446, column: 47, scope: !657)
!662 = !DILocation(line: 448, column: 5, scope: !657)
!663 = !{i64 2147942903}
!664 = !DILocation(line: 449, column: 23, scope: !657)
!665 = !DILocation(line: 449, column: 26, scope: !657)
!666 = !DILocation(line: 449, column: 30, scope: !657)
!667 = !DILocation(line: 449, column: 5, scope: !657)
!668 = !DILocation(line: 450, column: 5, scope: !657)
!669 = !{i64 2147942949}
!670 = !DILocation(line: 451, column: 1, scope: !657)
!671 = distinct !DISubprogram(name: "seqlock_rbegin", scope: !76, file: !76, line: 137, type: !548, scopeLine: 138, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2, retainedNodes: !143)
!672 = !DILocalVariable(name: "seq", arg: 1, scope: !671, file: !76, line: 137, type: !500)
!673 = !DILocation(line: 137, column: 27, scope: !671)
!674 = !DILocation(line: 139, column: 32, scope: !671)
!675 = !DILocation(line: 139, column: 12, scope: !671)
!676 = !DILocation(line: 139, column: 5, scope: !671)
!677 = distinct !DISubprogram(name: "seqlock_rend", scope: !76, file: !76, line: 154, type: !678, scopeLine: 155, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2, retainedNodes: !143)
!678 = !DISubroutineType(types: !679)
!679 = !{!409, !500, !404}
!680 = !DILocalVariable(name: "seq", arg: 1, scope: !677, file: !76, line: 154, type: !500)
!681 = !DILocation(line: 154, column: 25, scope: !677)
!682 = !DILocalVariable(name: "sv", arg: 2, scope: !677, file: !76, line: 154, type: !404)
!683 = !DILocation(line: 154, column: 41, scope: !677)
!684 = !DILocation(line: 156, column: 5, scope: !685)
!685 = distinct !DILexicalBlock(scope: !686, file: !76, line: 156, column: 5)
!686 = distinct !DILexicalBlock(scope: !677, file: !76, line: 156, column: 5)
!687 = !DILocation(line: 156, column: 5, scope: !686)
!688 = !DILocation(line: 157, column: 5, scope: !677)
!689 = !DILocation(line: 160, column: 32, scope: !677)
!690 = !DILocation(line: 160, column: 37, scope: !677)
!691 = !DILocation(line: 160, column: 12, scope: !677)
!692 = !DILocation(line: 160, column: 50, scope: !677)
!693 = !DILocation(line: 160, column: 47, scope: !677)
!694 = !DILocation(line: 160, column: 5, scope: !677)
!695 = distinct !DISubprogram(name: "vatomic_fence_acq", scope: !480, file: !480, line: 34, type: !135, scopeLine: 35, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2)
!696 = !DILocation(line: 36, column: 5, scope: !695)
!697 = !{i64 2147940627}
!698 = !DILocation(line: 38, column: 5, scope: !695)
!699 = !DILocation(line: 40, column: 5, scope: !695)
!700 = !{i64 2147940673}
!701 = !DILocation(line: 41, column: 1, scope: !695)
!702 = distinct !DISubprogram(name: "seqlock_init", scope: !76, file: !76, line: 65, type: !498, scopeLine: 66, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2, retainedNodes: !143)
!703 = !DILocalVariable(name: "seq", arg: 1, scope: !702, file: !76, line: 65, type: !500)
!704 = !DILocation(line: 65, column: 25, scope: !702)
!705 = !DILocation(line: 67, column: 26, scope: !702)
!706 = !DILocation(line: 67, column: 31, scope: !702)
!707 = !DILocation(line: 67, column: 5, scope: !702)
!708 = !DILocation(line: 68, column: 1, scope: !702)
!709 = distinct !DISubprogram(name: "vatomic32_init", scope: !617, file: !617, line: 4190, type: !532, scopeLine: 4191, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2, retainedNodes: !143)
!710 = !DILocalVariable(name: "a", arg: 1, scope: !709, file: !617, line: 4190, type: !483)
!711 = !DILocation(line: 4190, column: 29, scope: !709)
!712 = !DILocalVariable(name: "v", arg: 2, scope: !709, file: !617, line: 4190, type: !6)
!713 = !DILocation(line: 4190, column: 42, scope: !709)
!714 = !DILocation(line: 4192, column: 21, scope: !709)
!715 = !DILocation(line: 4192, column: 24, scope: !709)
!716 = !DILocation(line: 4192, column: 5, scope: !709)
!717 = !DILocation(line: 4193, column: 1, scope: !709)
!718 = distinct !DISubprogram(name: "vatomic32_write", scope: !480, file: !480, line: 433, type: !532, scopeLine: 434, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2, retainedNodes: !143)
!719 = !DILocalVariable(name: "a", arg: 1, scope: !718, file: !480, line: 433, type: !483)
!720 = !DILocation(line: 433, column: 30, scope: !718)
!721 = !DILocalVariable(name: "v", arg: 2, scope: !718, file: !480, line: 433, type: !6)
!722 = !DILocation(line: 433, column: 43, scope: !718)
!723 = !DILocation(line: 435, column: 5, scope: !718)
!724 = !{i64 2147942819}
!725 = !DILocation(line: 436, column: 23, scope: !718)
!726 = !DILocation(line: 436, column: 26, scope: !718)
!727 = !DILocation(line: 436, column: 30, scope: !718)
!728 = !DILocation(line: 436, column: 5, scope: !718)
!729 = !DILocation(line: 437, column: 5, scope: !718)
!730 = !{i64 2147942865}
!731 = !DILocation(line: 438, column: 1, scope: !718)
