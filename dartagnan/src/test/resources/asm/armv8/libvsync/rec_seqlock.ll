; ModuleID = '/opt/libvsync/test/spinlock/rec_seqlock.c'
source_filename = "/opt/libvsync/test/spinlock/rec_seqlock.c"
target datalayout = "e-m:e-i8:8:32-i16:16:32-i64:64-i128:128-n32:64-S128-Fn32"
target triple = "aarch64-unknown-linux-gnu"

%struct.rec_seqlock_s = type { %struct.seqlock_s, %struct.vatomic32_s, i32, [116 x i8] }
%struct.seqlock_s = type { %struct.vatomic32_s }
%struct.vatomic32_s = type { i32 }

@lock = dso_local global %struct.rec_seqlock_s zeroinitializer, align 128, !dbg !0
@g_cs_x = dso_local global i32 0, align 4, !dbg !50
@g_cs_y = dso_local global i32 0, align 4, !dbg !52
@.str = private unnamed_addr constant [7 x i8] c"a == b\00", align 1, !dbg !18
@.str.1 = private unnamed_addr constant [42 x i8] c"/opt/libvsync/test/spinlock/rec_seqlock.c\00", align 1, !dbg !25
@__PRETTY_FUNCTION__.reader_cs = private unnamed_addr constant [26 x i8] c"void reader_cs(vuint32_t)\00", align 1, !dbg !30
@.str.2 = private unnamed_addr constant [13 x i8] c"(s % 2) == 0\00", align 1, !dbg !36
@.str.3 = private unnamed_addr constant [7 x i8] c"x == y\00", align 1, !dbg !41
@__PRETTY_FUNCTION__.fini = private unnamed_addr constant [16 x i8] c"void fini(void)\00", align 1, !dbg !43
@.str.4 = private unnamed_addr constant [7 x i8] c"x == 3\00", align 1, !dbg !48
@.str.5 = private unnamed_addr constant [23 x i8] c"this value is reserved\00", align 1, !dbg !54
@.str.6 = private unnamed_addr constant [48 x i8] c"id != (4294967295U) && \22this value is reserved\22\00", align 1, !dbg !60
@.str.7 = private unnamed_addr constant [51 x i8] c"/opt/libvsync/include/vsync/spinlock/rec_seqlock.h\00", align 1, !dbg !65
@__PRETTY_FUNCTION__.rec_seqlock_acquire = private unnamed_addr constant [53 x i8] c"void rec_seqlock_acquire(rec_seqlock_t *, vuint32_t)\00", align 1, !dbg !70
@.str.8 = private unnamed_addr constant [21 x i8] c"(((count)&1U) == 0U)\00", align 1, !dbg !75
@.str.9 = private unnamed_addr constant [47 x i8] c"/opt/libvsync/include/vsync/spinlock/seqlock.h\00", align 1, !dbg !81
@__PRETTY_FUNCTION__._seqlock_await_even = private unnamed_addr constant [44 x i8] c"seqvalue_t _seqlock_await_even(seqlock_t *)\00", align 1, !dbg !86
@.str.10 = private unnamed_addr constant [27 x i8] c"(cur_val & 0x1UL) == 0x1UL\00", align 1, !dbg !91
@__PRETTY_FUNCTION__.seqlock_release = private unnamed_addr constant [34 x i8] c"void seqlock_release(seqlock_t *)\00", align 1, !dbg !96
@.str.11 = private unnamed_addr constant [18 x i8] c"(((sv)&1U) == 0U)\00", align 1, !dbg !101
@__PRETTY_FUNCTION__.seqlock_rend = private unnamed_addr constant [46 x i8] c"vbool_t seqlock_rend(seqlock_t *, seqvalue_t)\00", align 1, !dbg !106

; Function Attrs: noinline nounwind optnone uwtable
define dso_local void @post() #0 !dbg !134 {
  ret void, !dbg !138
}

; Function Attrs: noinline nounwind optnone uwtable
define dso_local void @check() #0 !dbg !139 {
  ret void, !dbg !140
}

; Function Attrs: noinline nounwind optnone uwtable
define dso_local void @writer_acquire(i32 noundef %0) #0 !dbg !141 {
  %2 = alloca i32, align 4
  store i32 %0, ptr %2, align 4
    #dbg_declare(ptr %2, !145, !DIExpression(), !146)
  br label %3, !dbg !147

3:                                                ; preds = %1
  br label %4, !dbg !148

4:                                                ; preds = %3
  %5 = load i32, ptr %2, align 4, !dbg !150
  br label %6, !dbg !150

6:                                                ; preds = %4
  br label %7, !dbg !152

7:                                                ; preds = %6
  br label %8, !dbg !150

8:                                                ; preds = %7
  br label %9, !dbg !148

9:                                                ; preds = %8
  ret void, !dbg !154
}

; Function Attrs: noinline nounwind optnone uwtable
define dso_local void @writer_release(i32 noundef %0) #0 !dbg !155 {
  %2 = alloca i32, align 4
  store i32 %0, ptr %2, align 4
    #dbg_declare(ptr %2, !156, !DIExpression(), !157)
  br label %3, !dbg !158

3:                                                ; preds = %1
  br label %4, !dbg !159

4:                                                ; preds = %3
  %5 = load i32, ptr %2, align 4, !dbg !161
  br label %6, !dbg !161

6:                                                ; preds = %4
  br label %7, !dbg !163

7:                                                ; preds = %6
  br label %8, !dbg !161

8:                                                ; preds = %7
  br label %9, !dbg !159

9:                                                ; preds = %8
  ret void, !dbg !165
}

; Function Attrs: noinline nounwind optnone uwtable
define dso_local void @reader_acquire(i32 noundef %0) #0 !dbg !166 {
  %2 = alloca i32, align 4
  store i32 %0, ptr %2, align 4
    #dbg_declare(ptr %2, !167, !DIExpression(), !168)
  br label %3, !dbg !169

3:                                                ; preds = %1
  br label %4, !dbg !170

4:                                                ; preds = %3
  %5 = load i32, ptr %2, align 4, !dbg !172
  br label %6, !dbg !172

6:                                                ; preds = %4
  br label %7, !dbg !174

7:                                                ; preds = %6
  br label %8, !dbg !172

8:                                                ; preds = %7
  br label %9, !dbg !170

9:                                                ; preds = %8
  ret void, !dbg !176
}

; Function Attrs: noinline nounwind optnone uwtable
define dso_local void @reader_release(i32 noundef %0) #0 !dbg !177 {
  %2 = alloca i32, align 4
  store i32 %0, ptr %2, align 4
    #dbg_declare(ptr %2, !178, !DIExpression(), !179)
  br label %3, !dbg !180

3:                                                ; preds = %1
  br label %4, !dbg !181

4:                                                ; preds = %3
  %5 = load i32, ptr %2, align 4, !dbg !183
  br label %6, !dbg !183

6:                                                ; preds = %4
  br label %7, !dbg !185

7:                                                ; preds = %6
  br label %8, !dbg !183

8:                                                ; preds = %7
  br label %9, !dbg !181

9:                                                ; preds = %8
  ret void, !dbg !187
}

; Function Attrs: noinline nounwind optnone uwtable
define dso_local i32 @main() #0 !dbg !188 {
  %1 = alloca i32, align 4
  %2 = alloca [4 x i64], align 8
  %3 = alloca i64, align 8
  %4 = alloca i64, align 8
  %5 = alloca i64, align 8
  store i32 0, ptr %1, align 4
    #dbg_declare(ptr %2, !192, !DIExpression(), !198)
  call void @init(), !dbg !199
    #dbg_declare(ptr %3, !200, !DIExpression(), !202)
  store i64 0, ptr %3, align 8, !dbg !202
  br label %6, !dbg !203

6:                                                ; preds = %15, %0
  %7 = load i64, ptr %3, align 8, !dbg !204
  %8 = icmp ult i64 %7, 3, !dbg !206
  br i1 %8, label %9, label %18, !dbg !207

9:                                                ; preds = %6
  %10 = load i64, ptr %3, align 8, !dbg !208
  %11 = getelementptr inbounds [4 x i64], ptr %2, i64 0, i64 %10, !dbg !210
  %12 = load i64, ptr %3, align 8, !dbg !211
  %13 = inttoptr i64 %12 to ptr, !dbg !212
  %14 = call i32 @pthread_create(ptr noundef %11, ptr noundef null, ptr noundef @writer, ptr noundef %13) #4, !dbg !213
  br label %15, !dbg !214

15:                                               ; preds = %9
  %16 = load i64, ptr %3, align 8, !dbg !215
  %17 = add i64 %16, 1, !dbg !215
  store i64 %17, ptr %3, align 8, !dbg !215
  br label %6, !dbg !216, !llvm.loop !217

18:                                               ; preds = %6
    #dbg_declare(ptr %4, !220, !DIExpression(), !222)
  store i64 3, ptr %4, align 8, !dbg !222
  br label %19, !dbg !223

19:                                               ; preds = %28, %18
  %20 = load i64, ptr %4, align 8, !dbg !224
  %21 = icmp ult i64 %20, 4, !dbg !226
  br i1 %21, label %22, label %31, !dbg !227

22:                                               ; preds = %19
  %23 = load i64, ptr %4, align 8, !dbg !228
  %24 = getelementptr inbounds [4 x i64], ptr %2, i64 0, i64 %23, !dbg !230
  %25 = load i64, ptr %4, align 8, !dbg !231
  %26 = inttoptr i64 %25 to ptr, !dbg !232
  %27 = call i32 @pthread_create(ptr noundef %24, ptr noundef null, ptr noundef @reader, ptr noundef %26) #4, !dbg !233
  br label %28, !dbg !234

28:                                               ; preds = %22
  %29 = load i64, ptr %4, align 8, !dbg !235
  %30 = add i64 %29, 1, !dbg !235
  store i64 %30, ptr %4, align 8, !dbg !235
  br label %19, !dbg !236, !llvm.loop !237

31:                                               ; preds = %19
  call void @post(), !dbg !239
    #dbg_declare(ptr %5, !240, !DIExpression(), !242)
  store i64 0, ptr %5, align 8, !dbg !242
  br label %32, !dbg !243

32:                                               ; preds = %40, %31
  %33 = load i64, ptr %5, align 8, !dbg !244
  %34 = icmp ult i64 %33, 4, !dbg !246
  br i1 %34, label %35, label %43, !dbg !247

35:                                               ; preds = %32
  %36 = load i64, ptr %5, align 8, !dbg !248
  %37 = getelementptr inbounds [4 x i64], ptr %2, i64 0, i64 %36, !dbg !250
  %38 = load i64, ptr %37, align 8, !dbg !250
  %39 = call i32 @pthread_join(i64 noundef %38, ptr noundef null), !dbg !251
  br label %40, !dbg !252

40:                                               ; preds = %35
  %41 = load i64, ptr %5, align 8, !dbg !253
  %42 = add i64 %41, 1, !dbg !253
  store i64 %42, ptr %5, align 8, !dbg !253
  br label %32, !dbg !254, !llvm.loop !255

43:                                               ; preds = %32
  call void @check(), !dbg !257
  call void @fini(), !dbg !258
  ret i32 0, !dbg !259
}

; Function Attrs: noinline nounwind optnone uwtable
define dso_local void @init() #0 !dbg !260 {
  call void @rec_seqlock_init(ptr noundef @lock), !dbg !261
  ret void, !dbg !262
}

; Function Attrs: nounwind
declare i32 @pthread_create(ptr noundef, ptr noundef, ptr noundef, ptr noundef) #1

; Function Attrs: noinline nounwind optnone uwtable
define internal ptr @writer(ptr noundef %0) #0 !dbg !263 {
  %2 = alloca ptr, align 8
  %3 = alloca i32, align 4
  store ptr %0, ptr %2, align 8
    #dbg_declare(ptr %2, !266, !DIExpression(), !267)
    #dbg_declare(ptr %3, !268, !DIExpression(), !269)
  %4 = load ptr, ptr %2, align 8, !dbg !270
  %5 = ptrtoint ptr %4 to i64, !dbg !271
  %6 = trunc i64 %5 to i32, !dbg !272
  store i32 %6, ptr %3, align 4, !dbg !269
  %7 = load i32, ptr %3, align 4, !dbg !273
  call void @writer_acquire(i32 noundef %7), !dbg !274
  %8 = load i32, ptr %3, align 4, !dbg !275
  call void @writer_cs(i32 noundef %8), !dbg !276
  %9 = load i32, ptr %3, align 4, !dbg !277
  call void @writer_release(i32 noundef %9), !dbg !278
  ret ptr null, !dbg !279
}

; Function Attrs: noinline nounwind optnone uwtable
define internal ptr @reader(ptr noundef %0) #0 !dbg !280 {
  %2 = alloca ptr, align 8
  %3 = alloca i32, align 4
  store ptr %0, ptr %2, align 8
    #dbg_declare(ptr %2, !281, !DIExpression(), !282)
    #dbg_declare(ptr %3, !283, !DIExpression(), !284)
  %4 = load ptr, ptr %2, align 8, !dbg !285
  %5 = ptrtoint ptr %4 to i64, !dbg !286
  %6 = trunc i64 %5 to i32, !dbg !287
  store i32 %6, ptr %3, align 4, !dbg !284
  %7 = load i32, ptr %3, align 4, !dbg !288
  call void @reader_acquire(i32 noundef %7), !dbg !289
  %8 = load i32, ptr %3, align 4, !dbg !290
  call void @reader_cs(i32 noundef %8), !dbg !291
  %9 = load i32, ptr %3, align 4, !dbg !292
  call void @reader_release(i32 noundef %9), !dbg !293
  ret ptr null, !dbg !294
}

declare i32 @pthread_join(i64 noundef, ptr noundef) #2

; Function Attrs: noinline nounwind optnone uwtable
define dso_local void @fini() #0 !dbg !295 {
  %1 = alloca i32, align 4
  %2 = alloca i32, align 4
    #dbg_declare(ptr %1, !296, !DIExpression(), !297)
  %3 = load i32, ptr @g_cs_x, align 4, !dbg !298
  store i32 %3, ptr %1, align 4, !dbg !297
    #dbg_declare(ptr %2, !299, !DIExpression(), !300)
  %4 = load i32, ptr @g_cs_y, align 4, !dbg !301
  store i32 %4, ptr %2, align 4, !dbg !300
  %5 = load i32, ptr %1, align 4, !dbg !302
  %6 = load i32, ptr %2, align 4, !dbg !302
  %7 = icmp eq i32 %5, %6, !dbg !302
  br i1 %7, label %8, label %9, !dbg !305

8:                                                ; preds = %0
  br label %10, !dbg !305

9:                                                ; preds = %0
  call void @__assert_fail(ptr noundef @.str.3, ptr noundef @.str.1, i32 noundef 78, ptr noundef @__PRETTY_FUNCTION__.fini) #5, !dbg !302
  unreachable, !dbg !302

10:                                               ; preds = %8
  %11 = load i32, ptr %1, align 4, !dbg !306
  %12 = icmp eq i32 %11, 3, !dbg !306
  br i1 %12, label %13, label %14, !dbg !309

13:                                               ; preds = %10
  br label %15, !dbg !309

14:                                               ; preds = %10
  call void @__assert_fail(ptr noundef @.str.4, ptr noundef @.str.1, i32 noundef 79, ptr noundef @__PRETTY_FUNCTION__.fini) #5, !dbg !306
  unreachable, !dbg !306

15:                                               ; preds = %13
  br label %16, !dbg !310

16:                                               ; preds = %15
  br label %17, !dbg !311

17:                                               ; preds = %16
  %18 = load i32, ptr %1, align 4, !dbg !313
  br label %19, !dbg !313

19:                                               ; preds = %17
  %20 = load i32, ptr %2, align 4, !dbg !315
  br label %21, !dbg !315

21:                                               ; preds = %19
  br label %22, !dbg !317

22:                                               ; preds = %21
  br label %23, !dbg !315

23:                                               ; preds = %22
  br label %24, !dbg !313

24:                                               ; preds = %23
  br label %25, !dbg !311

25:                                               ; preds = %24
  ret void, !dbg !319
}

; Function Attrs: noinline nounwind optnone uwtable
define dso_local void @writer_cs(i32 noundef %0) #0 !dbg !320 {
  %2 = alloca i32, align 4
  %3 = alloca i64, align 8
  store i32 %0, ptr %2, align 4
    #dbg_declare(ptr %2, !321, !DIExpression(), !322)
    #dbg_declare(ptr %3, !323, !DIExpression(), !327)
  store i64 0, ptr %3, align 8, !dbg !327
  store i64 0, ptr %3, align 8, !dbg !328
  br label %4, !dbg !330

4:                                                ; preds = %9, %1
  %5 = load i64, ptr %3, align 8, !dbg !331
  %6 = icmp ult i64 %5, 2, !dbg !333
  br i1 %6, label %7, label %12, !dbg !334

7:                                                ; preds = %4
  %8 = load i32, ptr %2, align 4, !dbg !335
  call void @rec_seqlock_acquire(ptr noundef @lock, i32 noundef %8), !dbg !337
  br label %9, !dbg !338

9:                                                ; preds = %7
  %10 = load i64, ptr %3, align 8, !dbg !339
  %11 = add i64 %10, 1, !dbg !339
  store i64 %11, ptr %3, align 8, !dbg !339
  br label %4, !dbg !340, !llvm.loop !341

12:                                               ; preds = %4
  %13 = load i32, ptr @g_cs_x, align 4, !dbg !343
  %14 = add i32 %13, 1, !dbg !343
  store i32 %14, ptr @g_cs_x, align 4, !dbg !343
  %15 = load i32, ptr @g_cs_y, align 4, !dbg !344
  %16 = add i32 %15, 1, !dbg !344
  store i32 %16, ptr @g_cs_y, align 4, !dbg !344
  store i64 0, ptr %3, align 8, !dbg !345
  br label %17, !dbg !347

17:                                               ; preds = %21, %12
  %18 = load i64, ptr %3, align 8, !dbg !348
  %19 = icmp ult i64 %18, 2, !dbg !350
  br i1 %19, label %20, label %24, !dbg !351

20:                                               ; preds = %17
  call void @rec_seqlock_release(ptr noundef @lock), !dbg !352
  br label %21, !dbg !354

21:                                               ; preds = %20
  %22 = load i64, ptr %3, align 8, !dbg !355
  %23 = add i64 %22, 1, !dbg !355
  store i64 %23, ptr %3, align 8, !dbg !355
  br label %17, !dbg !356, !llvm.loop !357

24:                                               ; preds = %17
  ret void, !dbg !359
}

; Function Attrs: noinline nounwind optnone uwtable
define internal void @rec_seqlock_acquire(ptr noundef %0, i32 noundef %1) #0 !dbg !360 {
  %3 = alloca ptr, align 8
  %4 = alloca i32, align 4
  store ptr %0, ptr %3, align 8
    #dbg_declare(ptr %3, !364, !DIExpression(), !365)
  store i32 %1, ptr %4, align 4
    #dbg_declare(ptr %4, !366, !DIExpression(), !365)
  %5 = load i32, ptr %4, align 4, !dbg !367
  %6 = icmp ne i32 %5, -1, !dbg !367
  br i1 %6, label %7, label %9, !dbg !367

7:                                                ; preds = %2
  br i1 true, label %8, label %9, !dbg !370

8:                                                ; preds = %7
  br label %10, !dbg !370

9:                                                ; preds = %7, %2
  call void @__assert_fail(ptr noundef @.str.6, ptr noundef @.str.7, i32 noundef 62, ptr noundef @__PRETTY_FUNCTION__.rec_seqlock_acquire) #5, !dbg !367
  unreachable, !dbg !367

10:                                               ; preds = %8
  %11 = load ptr, ptr %3, align 8, !dbg !371
  %12 = getelementptr inbounds %struct.rec_seqlock_s, ptr %11, i32 0, i32 1, !dbg !371
  %13 = call i32 @vatomic32_read_rlx(ptr noundef %12), !dbg !371
  %14 = load i32, ptr %4, align 4, !dbg !371
  %15 = icmp eq i32 %13, %14, !dbg !371
  br i1 %15, label %16, label %21, !dbg !365

16:                                               ; preds = %10
  %17 = load ptr, ptr %3, align 8, !dbg !373
  %18 = getelementptr inbounds %struct.rec_seqlock_s, ptr %17, i32 0, i32 2, !dbg !373
  %19 = load i32, ptr %18, align 8, !dbg !373
  %20 = add i32 %19, 1, !dbg !373
  store i32 %20, ptr %18, align 8, !dbg !373
  br label %27, !dbg !373

21:                                               ; preds = %10
  %22 = load ptr, ptr %3, align 8, !dbg !365
  %23 = getelementptr inbounds %struct.rec_seqlock_s, ptr %22, i32 0, i32 0, !dbg !365
  call void @seqlock_acquire(ptr noundef %23), !dbg !365
  %24 = load ptr, ptr %3, align 8, !dbg !365
  %25 = getelementptr inbounds %struct.rec_seqlock_s, ptr %24, i32 0, i32 1, !dbg !365
  %26 = load i32, ptr %4, align 4, !dbg !365
  call void @vatomic32_write_rlx(ptr noundef %25, i32 noundef %26), !dbg !365
  br label %27, !dbg !365

27:                                               ; preds = %21, %16
  ret void, !dbg !365
}

; Function Attrs: noinline nounwind optnone uwtable
define internal void @rec_seqlock_release(ptr noundef %0) #0 !dbg !375 {
  %2 = alloca ptr, align 8
  store ptr %0, ptr %2, align 8
    #dbg_declare(ptr %2, !378, !DIExpression(), !379)
  %3 = load ptr, ptr %2, align 8, !dbg !380
  %4 = getelementptr inbounds %struct.rec_seqlock_s, ptr %3, i32 0, i32 2, !dbg !380
  %5 = load i32, ptr %4, align 8, !dbg !380
  %6 = icmp eq i32 %5, 0, !dbg !380
  br i1 %6, label %7, label %12, !dbg !379

7:                                                ; preds = %1
  %8 = load ptr, ptr %2, align 8, !dbg !382
  %9 = getelementptr inbounds %struct.rec_seqlock_s, ptr %8, i32 0, i32 1, !dbg !382
  call void @vatomic32_write_rlx(ptr noundef %9, i32 noundef -1), !dbg !382
  %10 = load ptr, ptr %2, align 8, !dbg !382
  %11 = getelementptr inbounds %struct.rec_seqlock_s, ptr %10, i32 0, i32 0, !dbg !382
  call void @seqlock_release(ptr noundef %11), !dbg !382
  br label %17, !dbg !382

12:                                               ; preds = %1
  %13 = load ptr, ptr %2, align 8, !dbg !384
  %14 = getelementptr inbounds %struct.rec_seqlock_s, ptr %13, i32 0, i32 2, !dbg !384
  %15 = load i32, ptr %14, align 8, !dbg !384
  %16 = add i32 %15, -1, !dbg !384
  store i32 %16, ptr %14, align 8, !dbg !384
  br label %17

17:                                               ; preds = %12, %7
  ret void, !dbg !379
}

; Function Attrs: noinline nounwind optnone uwtable
define dso_local void @reader_cs(i32 noundef %0) #0 !dbg !386 {
  %2 = alloca i32, align 4
  %3 = alloca i32, align 4
  %4 = alloca i32, align 4
  %5 = alloca i32, align 4
  store i32 %0, ptr %2, align 4
    #dbg_declare(ptr %2, !387, !DIExpression(), !388)
    #dbg_declare(ptr %3, !389, !DIExpression(), !390)
  store i32 0, ptr %3, align 4, !dbg !390
    #dbg_declare(ptr %4, !391, !DIExpression(), !392)
  store i32 0, ptr %4, align 4, !dbg !392
    #dbg_declare(ptr %5, !393, !DIExpression(), !395)
  store i32 0, ptr %5, align 4, !dbg !395
  br label %6, !dbg !396

6:                                                ; preds = %10, %1
  %7 = call i32 @rec_seqlock_rbegin(ptr noundef @lock), !dbg !397
  store i32 %7, ptr %5, align 4, !dbg !399
  %8 = load i32, ptr @g_cs_x, align 4, !dbg !400
  store i32 %8, ptr %3, align 4, !dbg !401
  %9 = load i32, ptr @g_cs_y, align 4, !dbg !402
  store i32 %9, ptr %4, align 4, !dbg !403
  br label %10, !dbg !404

10:                                               ; preds = %6
  %11 = load i32, ptr %5, align 4, !dbg !405
  %12 = call i1 @rec_seqlock_rend(ptr noundef @lock, i32 noundef %11), !dbg !405
  %13 = xor i1 %12, true, !dbg !405
  br i1 %13, label %6, label %14, !dbg !404, !llvm.loop !406

14:                                               ; preds = %10
  %15 = load i32, ptr %3, align 4, !dbg !407
  %16 = load i32, ptr %4, align 4, !dbg !407
  %17 = icmp eq i32 %15, %16, !dbg !407
  br i1 %17, label %18, label %19, !dbg !410

18:                                               ; preds = %14
  br label %20, !dbg !410

19:                                               ; preds = %14
  call void @__assert_fail(ptr noundef @.str, ptr noundef @.str.1, i32 noundef 62, ptr noundef @__PRETTY_FUNCTION__.reader_cs) #5, !dbg !407
  unreachable, !dbg !407

20:                                               ; preds = %18
  %21 = load i32, ptr %5, align 4, !dbg !411
  %22 = urem i32 %21, 2, !dbg !411
  %23 = icmp eq i32 %22, 0, !dbg !411
  br i1 %23, label %24, label %25, !dbg !414

24:                                               ; preds = %20
  br label %26, !dbg !414

25:                                               ; preds = %20
  call void @__assert_fail(ptr noundef @.str.2, ptr noundef @.str.1, i32 noundef 63, ptr noundef @__PRETTY_FUNCTION__.reader_cs) #5, !dbg !411
  unreachable, !dbg !411

26:                                               ; preds = %24
  br label %27, !dbg !415

27:                                               ; preds = %26
  br label %28, !dbg !416

28:                                               ; preds = %27
  %29 = load i32, ptr %2, align 4, !dbg !418
  br label %30, !dbg !418

30:                                               ; preds = %28
  %31 = load i32, ptr %3, align 4, !dbg !420
  br label %32, !dbg !420

32:                                               ; preds = %30
  %33 = load i32, ptr %4, align 4, !dbg !422
  br label %34, !dbg !422

34:                                               ; preds = %32
  br label %35, !dbg !424

35:                                               ; preds = %34
  br label %36, !dbg !422

36:                                               ; preds = %35
  br label %37, !dbg !420

37:                                               ; preds = %36
  br label %38, !dbg !418

38:                                               ; preds = %37
  br label %39, !dbg !416

39:                                               ; preds = %38
  ret void, !dbg !426
}

; Function Attrs: noinline nounwind optnone uwtable
define internal i32 @rec_seqlock_rbegin(ptr noundef %0) #0 !dbg !427 {
  %2 = alloca ptr, align 8
  store ptr %0, ptr %2, align 8
    #dbg_declare(ptr %2, !430, !DIExpression(), !431)
  %3 = load ptr, ptr %2, align 8, !dbg !432
  %4 = getelementptr inbounds %struct.rec_seqlock_s, ptr %3, i32 0, i32 0, !dbg !433
  %5 = call i32 @seqlock_rbegin(ptr noundef %4), !dbg !434
  ret i32 %5, !dbg !435
}

; Function Attrs: noinline nounwind optnone uwtable
define internal i1 @rec_seqlock_rend(ptr noundef %0, i32 noundef %1) #0 !dbg !436 {
  %3 = alloca ptr, align 8
  %4 = alloca i32, align 4
  store ptr %0, ptr %3, align 8
    #dbg_declare(ptr %3, !441, !DIExpression(), !442)
  store i32 %1, ptr %4, align 4
    #dbg_declare(ptr %4, !443, !DIExpression(), !444)
  %5 = load ptr, ptr %3, align 8, !dbg !445
  %6 = getelementptr inbounds %struct.rec_seqlock_s, ptr %5, i32 0, i32 0, !dbg !446
  %7 = load i32, ptr %4, align 4, !dbg !447
  %8 = call i1 @seqlock_rend(ptr noundef %6, i32 noundef %7), !dbg !448
  ret i1 %8, !dbg !449
}

; Function Attrs: cold noreturn nounwind
declare void @__assert_fail(ptr noundef, ptr noundef, i32 noundef, ptr noundef) #3

; Function Attrs: noinline nounwind optnone uwtable
define internal void @rec_seqlock_init(ptr noundef %0) #0 !dbg !450 {
  %2 = alloca ptr, align 8
  store ptr %0, ptr %2, align 8
    #dbg_declare(ptr %2, !451, !DIExpression(), !452)
  %3 = load ptr, ptr %2, align 8, !dbg !452
  %4 = getelementptr inbounds %struct.rec_seqlock_s, ptr %3, i32 0, i32 0, !dbg !452
  call void @seqlock_init(ptr noundef %4), !dbg !452
  %5 = load ptr, ptr %2, align 8, !dbg !452
  %6 = getelementptr inbounds %struct.rec_seqlock_s, ptr %5, i32 0, i32 1, !dbg !452
  call void @vatomic32_init(ptr noundef %6, i32 noundef -1), !dbg !452
  %7 = load ptr, ptr %2, align 8, !dbg !452
  %8 = getelementptr inbounds %struct.rec_seqlock_s, ptr %7, i32 0, i32 2, !dbg !452
  store i32 0, ptr %8, align 8, !dbg !452
  ret void, !dbg !452
}

; Function Attrs: noinline nounwind optnone uwtable
define internal i32 @vatomic32_read_rlx(ptr noundef %0) #0 !dbg !453 {
  %2 = alloca ptr, align 8
  %3 = alloca i32, align 4
  store ptr %0, ptr %2, align 8
    #dbg_declare(ptr %2, !459, !DIExpression(), !460)
    #dbg_declare(ptr %3, !461, !DIExpression(), !462)
  %4 = load ptr, ptr %2, align 8, !dbg !463
  %5 = getelementptr inbounds %struct.vatomic32_s, ptr %4, i32 0, i32 0, !dbg !464
  %6 = call i32 asm sideeffect "ldr ${0:w}, $1", "=&r,*Q,~{memory}"(ptr elementtype(i32) %5) #4, !dbg !465, !srcloc !466
  store i32 %6, ptr %3, align 4, !dbg !465
  %7 = load i32, ptr %3, align 4, !dbg !467
  ret i32 %7, !dbg !468
}

; Function Attrs: noinline nounwind optnone uwtable
define internal void @seqlock_acquire(ptr noundef %0) #0 !dbg !469 {
  %2 = alloca ptr, align 8
  %3 = alloca i32, align 4
  %4 = alloca i32, align 4
  store ptr %0, ptr %2, align 8
    #dbg_declare(ptr %2, !473, !DIExpression(), !474)
    #dbg_declare(ptr %3, !475, !DIExpression(), !476)
  store i32 0, ptr %3, align 4, !dbg !476
    #dbg_declare(ptr %4, !477, !DIExpression(), !478)
  store i32 0, ptr %4, align 4, !dbg !478
  br label %5, !dbg !479

5:                                                ; preds = %19, %1
  %6 = load ptr, ptr %2, align 8, !dbg !480
  %7 = call i32 @_seqlock_await_even(ptr noundef %6), !dbg !482
  store i32 %7, ptr %3, align 4, !dbg !483
  %8 = load ptr, ptr %2, align 8, !dbg !484
  %9 = getelementptr inbounds %struct.seqlock_s, ptr %8, i32 0, i32 0, !dbg !485
  %10 = load i32, ptr %3, align 4, !dbg !486
  %11 = load i32, ptr %3, align 4, !dbg !487
  %12 = add i32 %11, 1, !dbg !488
  %13 = call i32 @vatomic32_cmpxchg_acq(ptr noundef %9, i32 noundef %10, i32 noundef %12), !dbg !489
  store i32 %13, ptr %4, align 4, !dbg !490
  %14 = load i32, ptr %4, align 4, !dbg !491
  %15 = load i32, ptr %3, align 4, !dbg !493
  %16 = icmp eq i32 %14, %15, !dbg !494
  br i1 %16, label %17, label %18, !dbg !495

17:                                               ; preds = %5
  br label %20, !dbg !496

18:                                               ; preds = %5
  br label %19, !dbg !498

19:                                               ; preds = %18
  br i1 true, label %5, label %20, !dbg !498, !llvm.loop !499

20:                                               ; preds = %19, %17
  call void @vatomic_fence_rel(), !dbg !501
  ret void, !dbg !502
}

; Function Attrs: noinline nounwind optnone uwtable
define internal void @vatomic32_write_rlx(ptr noundef %0, i32 noundef %1) #0 !dbg !503 {
  %3 = alloca ptr, align 8
  %4 = alloca i32, align 4
  store ptr %0, ptr %3, align 8
    #dbg_declare(ptr %3, !507, !DIExpression(), !508)
  store i32 %1, ptr %4, align 4
    #dbg_declare(ptr %4, !509, !DIExpression(), !510)
  %5 = load i32, ptr %4, align 4, !dbg !511
  %6 = load ptr, ptr %3, align 8, !dbg !512
  %7 = getelementptr inbounds %struct.vatomic32_s, ptr %6, i32 0, i32 0, !dbg !513
  call void asm sideeffect "str ${0:w}, $1", "r,*Q,~{memory}"(i32 %5, ptr elementtype(i32) %7) #4, !dbg !514, !srcloc !515
  ret void, !dbg !516
}

; Function Attrs: noinline nounwind optnone uwtable
define internal i32 @_seqlock_await_even(ptr noundef %0) #0 !dbg !517 {
  %2 = alloca ptr, align 8
  %3 = alloca i32, align 4
  store ptr %0, ptr %2, align 8
    #dbg_declare(ptr %2, !520, !DIExpression(), !521)
    #dbg_declare(ptr %3, !522, !DIExpression(), !523)
  %4 = load ptr, ptr %2, align 8, !dbg !524
  %5 = getelementptr inbounds %struct.seqlock_s, ptr %4, i32 0, i32 0, !dbg !525
  %6 = call i32 @vatomic32_read_acq(ptr noundef %5), !dbg !526
  store i32 %6, ptr %3, align 4, !dbg !523
  br label %7, !dbg !527

7:                                                ; preds = %11, %1
  %8 = load i32, ptr %3, align 4, !dbg !528
  %9 = and i32 %8, 1, !dbg !528
  %10 = icmp eq i32 %9, 1, !dbg !528
  br i1 %10, label %11, label %16, !dbg !527

11:                                               ; preds = %7
  %12 = load ptr, ptr %2, align 8, !dbg !529
  %13 = getelementptr inbounds %struct.seqlock_s, ptr %12, i32 0, i32 0, !dbg !531
  %14 = load i32, ptr %3, align 4, !dbg !532
  %15 = call i32 @vatomic32_await_neq_acq(ptr noundef %13, i32 noundef %14), !dbg !533
  store i32 %15, ptr %3, align 4, !dbg !534
  br label %7, !dbg !527, !llvm.loop !535

16:                                               ; preds = %7
  %17 = load i32, ptr %3, align 4, !dbg !537
  %18 = and i32 %17, 1, !dbg !537
  %19 = icmp eq i32 %18, 0, !dbg !537
  br i1 %19, label %20, label %21, !dbg !540

20:                                               ; preds = %16
  br label %22, !dbg !540

21:                                               ; preds = %16
  call void @__assert_fail(ptr noundef @.str.8, ptr noundef @.str.9, i32 noundef 54, ptr noundef @__PRETTY_FUNCTION__._seqlock_await_even) #5, !dbg !537
  unreachable, !dbg !537

22:                                               ; preds = %20
  %23 = load i32, ptr %3, align 4, !dbg !541
  ret i32 %23, !dbg !542
}

; Function Attrs: noinline nounwind optnone uwtable
define internal i32 @vatomic32_cmpxchg_acq(ptr noundef %0, i32 noundef %1, i32 noundef %2) #0 !dbg !543 {
  %4 = alloca ptr, align 8
  %5 = alloca i32, align 4
  %6 = alloca i32, align 4
  %7 = alloca i32, align 4
  %8 = alloca i32, align 4
  store ptr %0, ptr %4, align 8
    #dbg_declare(ptr %4, !547, !DIExpression(), !548)
  store i32 %1, ptr %5, align 4
    #dbg_declare(ptr %5, !549, !DIExpression(), !550)
  store i32 %2, ptr %6, align 4
    #dbg_declare(ptr %6, !551, !DIExpression(), !552)
    #dbg_declare(ptr %7, !553, !DIExpression(), !554)
    #dbg_declare(ptr %8, !555, !DIExpression(), !556)
  %9 = load i32, ptr %6, align 4, !dbg !557
  %10 = load i32, ptr %5, align 4, !dbg !558
  %11 = load ptr, ptr %4, align 8, !dbg !559
  %12 = getelementptr inbounds %struct.vatomic32_s, ptr %11, i32 0, i32 0, !dbg !560
  %13 = call { i32, i32 } asm sideeffect "prfm pstl1strm, $4\0A1:\0Aldaxr ${0:w}, $4\0Acmp ${0:w}, ${3:w}\0Ab.ne 2f\0Astxr  ${1:w}, ${2:w}, $4\0Acbnz ${1:w}, 1b\0A2:\0A", "=&r,=&r,r,r,*Q,~{memory},~{cc}"(i32 %9, i32 %10, ptr elementtype(i32) %12) #4, !dbg !561, !srcloc !562
  %14 = extractvalue { i32, i32 } %13, 0, !dbg !561
  %15 = extractvalue { i32, i32 } %13, 1, !dbg !561
  store i32 %14, ptr %7, align 4, !dbg !561
  store i32 %15, ptr %8, align 4, !dbg !561
  %16 = load i32, ptr %7, align 4, !dbg !563
  ret i32 %16, !dbg !564
}

; Function Attrs: noinline nounwind optnone uwtable
define internal void @vatomic_fence_rel() #0 !dbg !565 {
  call void asm sideeffect "dmb ish", "~{memory}"() #4, !dbg !566, !srcloc !567
  ret void, !dbg !568
}

; Function Attrs: noinline nounwind optnone uwtable
define internal i32 @vatomic32_read_acq(ptr noundef %0) #0 !dbg !569 {
  %2 = alloca ptr, align 8
  %3 = alloca i32, align 4
  store ptr %0, ptr %2, align 8
    #dbg_declare(ptr %2, !570, !DIExpression(), !571)
    #dbg_declare(ptr %3, !572, !DIExpression(), !573)
  %4 = load ptr, ptr %2, align 8, !dbg !574
  %5 = getelementptr inbounds %struct.vatomic32_s, ptr %4, i32 0, i32 0, !dbg !575
  %6 = call i32 asm sideeffect "ldar ${0:w}, $1", "=&r,*Q,~{memory}"(ptr elementtype(i32) %5) #4, !dbg !576, !srcloc !577
  store i32 %6, ptr %3, align 4, !dbg !576
  %7 = load i32, ptr %3, align 4, !dbg !578
  ret i32 %7, !dbg !579
}

; Function Attrs: noinline nounwind optnone uwtable
define internal i32 @vatomic32_await_neq_acq(ptr noundef %0, i32 noundef %1) #0 !dbg !580 {
  %3 = alloca ptr, align 8
  %4 = alloca i32, align 4
  %5 = alloca i32, align 4
  store ptr %0, ptr %3, align 8
    #dbg_declare(ptr %3, !583, !DIExpression(), !584)
  store i32 %1, ptr %4, align 4
    #dbg_declare(ptr %4, !585, !DIExpression(), !586)
    #dbg_declare(ptr %5, !587, !DIExpression(), !588)
  %6 = load i32, ptr %4, align 4, !dbg !589
  %7 = load ptr, ptr %3, align 8, !dbg !590
  %8 = getelementptr inbounds %struct.vatomic32_s, ptr %7, i32 0, i32 0, !dbg !591
  %9 = call i32 asm sideeffect "ldar ${0:w}, $2\0Acmp ${0:w}, ${1:w}\0Ab.ne 2f\0Asevl\0A.align 5\0A1:\0Awfe\0Aldaxr ${0:w}, $2\0Acmp ${0:w},  ${1:w}\0Ab.eq 1b\0A2:\0A", "=&r,r,*Q,~{memory},~{cc}"(i32 %6, ptr elementtype(i32) %8) #4, !dbg !592, !srcloc !593
  store i32 %9, ptr %5, align 4, !dbg !592
  %10 = load i32, ptr %5, align 4, !dbg !594
  ret i32 %10, !dbg !595
}

; Function Attrs: noinline nounwind optnone uwtable
define internal void @seqlock_release(ptr noundef %0) #0 !dbg !596 {
  %2 = alloca ptr, align 8
  %3 = alloca i32, align 4
  store ptr %0, ptr %2, align 8
    #dbg_declare(ptr %2, !597, !DIExpression(), !598)
    #dbg_declare(ptr %3, !599, !DIExpression(), !600)
  %4 = load ptr, ptr %2, align 8, !dbg !601
  %5 = getelementptr inbounds %struct.seqlock_s, ptr %4, i32 0, i32 0, !dbg !602
  %6 = call i32 @vatomic32_read_rlx(ptr noundef %5), !dbg !603
  store i32 %6, ptr %3, align 4, !dbg !600
  %7 = load i32, ptr %3, align 4, !dbg !604
  %8 = zext i32 %7 to i64, !dbg !604
  %9 = and i64 %8, 1, !dbg !604
  %10 = icmp eq i64 %9, 1, !dbg !604
  br i1 %10, label %11, label %12, !dbg !607

11:                                               ; preds = %1
  br label %13, !dbg !607

12:                                               ; preds = %1
  call void @__assert_fail(ptr noundef @.str.10, ptr noundef @.str.9, i32 noundef 118, ptr noundef @__PRETTY_FUNCTION__.seqlock_release) #5, !dbg !604
  unreachable, !dbg !604

13:                                               ; preds = %11
  %14 = load ptr, ptr %2, align 8, !dbg !608
  %15 = getelementptr inbounds %struct.seqlock_s, ptr %14, i32 0, i32 0, !dbg !609
  %16 = load i32, ptr %3, align 4, !dbg !610
  %17 = add i32 %16, 1, !dbg !611
  call void @vatomic32_write_rel(ptr noundef %15, i32 noundef %17), !dbg !612
  ret void, !dbg !613
}

; Function Attrs: noinline nounwind optnone uwtable
define internal void @vatomic32_write_rel(ptr noundef %0, i32 noundef %1) #0 !dbg !614 {
  %3 = alloca ptr, align 8
  %4 = alloca i32, align 4
  store ptr %0, ptr %3, align 8
    #dbg_declare(ptr %3, !615, !DIExpression(), !616)
  store i32 %1, ptr %4, align 4
    #dbg_declare(ptr %4, !617, !DIExpression(), !618)
  %5 = load i32, ptr %4, align 4, !dbg !619
  %6 = load ptr, ptr %3, align 8, !dbg !620
  %7 = getelementptr inbounds %struct.vatomic32_s, ptr %6, i32 0, i32 0, !dbg !621
  call void asm sideeffect "stlr ${0:w}, $1", "r,*Q,~{memory}"(i32 %5, ptr elementtype(i32) %7) #4, !dbg !622, !srcloc !623
  ret void, !dbg !624
}

; Function Attrs: noinline nounwind optnone uwtable
define internal i32 @seqlock_rbegin(ptr noundef %0) #0 !dbg !625 {
  %2 = alloca ptr, align 8
  store ptr %0, ptr %2, align 8
    #dbg_declare(ptr %2, !626, !DIExpression(), !627)
  %3 = load ptr, ptr %2, align 8, !dbg !628
  %4 = call i32 @_seqlock_await_even(ptr noundef %3), !dbg !629
  ret i32 %4, !dbg !630
}

; Function Attrs: noinline nounwind optnone uwtable
define internal i1 @seqlock_rend(ptr noundef %0, i32 noundef %1) #0 !dbg !631 {
  %3 = alloca ptr, align 8
  %4 = alloca i32, align 4
  store ptr %0, ptr %3, align 8
    #dbg_declare(ptr %3, !634, !DIExpression(), !635)
  store i32 %1, ptr %4, align 4
    #dbg_declare(ptr %4, !636, !DIExpression(), !637)
  %5 = load i32, ptr %4, align 4, !dbg !638
  %6 = and i32 %5, 1, !dbg !638
  %7 = icmp eq i32 %6, 0, !dbg !638
  br i1 %7, label %8, label %9, !dbg !641

8:                                                ; preds = %2
  br label %10, !dbg !641

9:                                                ; preds = %2
  call void @__assert_fail(ptr noundef @.str.11, ptr noundef @.str.9, i32 noundef 156, ptr noundef @__PRETTY_FUNCTION__.seqlock_rend) #5, !dbg !638
  unreachable, !dbg !638

10:                                               ; preds = %8
  call void @vatomic_fence_acq(), !dbg !642
  %11 = load ptr, ptr %3, align 8, !dbg !643
  %12 = getelementptr inbounds %struct.seqlock_s, ptr %11, i32 0, i32 0, !dbg !644
  %13 = call i32 @vatomic32_read_rlx(ptr noundef %12), !dbg !645
  %14 = load i32, ptr %4, align 4, !dbg !646
  %15 = icmp eq i32 %13, %14, !dbg !647
  ret i1 %15, !dbg !648
}

; Function Attrs: noinline nounwind optnone uwtable
define internal void @vatomic_fence_acq() #0 !dbg !649 {
  call void asm sideeffect "dmb ishld", "~{memory}"() #4, !dbg !650, !srcloc !651
  ret void, !dbg !652
}

; Function Attrs: noinline nounwind optnone uwtable
define internal void @seqlock_init(ptr noundef %0) #0 !dbg !653 {
  %2 = alloca ptr, align 8
  store ptr %0, ptr %2, align 8
    #dbg_declare(ptr %2, !654, !DIExpression(), !655)
  %3 = load ptr, ptr %2, align 8, !dbg !656
  %4 = getelementptr inbounds %struct.seqlock_s, ptr %3, i32 0, i32 0, !dbg !657
  call void @vatomic32_write_rlx(ptr noundef %4, i32 noundef 0), !dbg !658
  ret void, !dbg !659
}

; Function Attrs: noinline nounwind optnone uwtable
define internal void @vatomic32_init(ptr noundef %0, i32 noundef %1) #0 !dbg !660 {
  %3 = alloca ptr, align 8
  %4 = alloca i32, align 4
  store ptr %0, ptr %3, align 8
    #dbg_declare(ptr %3, !662, !DIExpression(), !663)
  store i32 %1, ptr %4, align 4
    #dbg_declare(ptr %4, !664, !DIExpression(), !665)
  %5 = load ptr, ptr %3, align 8, !dbg !666
  %6 = load i32, ptr %4, align 4, !dbg !667
  call void @vatomic32_write(ptr noundef %5, i32 noundef %6), !dbg !668
  ret void, !dbg !669
}

; Function Attrs: noinline nounwind optnone uwtable
define internal void @vatomic32_write(ptr noundef %0, i32 noundef %1) #0 !dbg !670 {
  %3 = alloca ptr, align 8
  %4 = alloca i32, align 4
  store ptr %0, ptr %3, align 8
    #dbg_declare(ptr %3, !671, !DIExpression(), !672)
  store i32 %1, ptr %4, align 4
    #dbg_declare(ptr %4, !673, !DIExpression(), !674)
  %5 = load i32, ptr %4, align 4, !dbg !675
  %6 = load ptr, ptr %3, align 8, !dbg !676
  %7 = getelementptr inbounds %struct.vatomic32_s, ptr %6, i32 0, i32 0, !dbg !677
  call void asm sideeffect "stlr ${0:w}, $1", "r,*Q,~{memory}"(i32 %5, ptr elementtype(i32) %7) #4, !dbg !678, !srcloc !679
  ret void, !dbg !680
}

attributes #0 = { noinline nounwind optnone uwtable "frame-pointer"="non-leaf" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="generic" "target-features"="+fp-armv8,+neon,+v8a,-fmv" }
attributes #1 = { nounwind "frame-pointer"="non-leaf" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="generic" "target-features"="+fp-armv8,+neon,+v8a,-fmv" }
attributes #2 = { "frame-pointer"="non-leaf" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="generic" "target-features"="+fp-armv8,+neon,+v8a,-fmv" }
attributes #3 = { cold noreturn nounwind "frame-pointer"="non-leaf" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="generic" "target-features"="+fp-armv8,+neon,+v8a,-fmv" }
attributes #4 = { nounwind }
attributes #5 = { cold noreturn nounwind }

!llvm.dbg.cu = !{!2}
!llvm.module.flags = !{!126, !127, !128, !129, !130, !131, !132}
!llvm.ident = !{!133}

!0 = !DIGlobalVariableExpression(var: !1, expr: !DIExpression())
!1 = distinct !DIGlobalVariable(name: "lock", scope: !2, file: !20, line: 27, type: !111, isLocal: false, isDefinition: true)
!2 = distinct !DICompileUnit(language: DW_LANG_C11, file: !3, producer: "Debian clang version 19.1.7 (3+b1)", isOptimized: false, runtimeVersion: 0, emissionKind: FullDebug, retainedTypes: !4, globals: !17, splitDebugInlining: false, nameTableKind: None)
!3 = !DIFile(filename: "/opt/libvsync/test/spinlock/rec_seqlock.c", directory: "/opt/dat3m", checksumkind: CSK_MD5, checksum: "84779c2b33cd3a04364228bc6e086e05")
!4 = !{!5, !6, !13}
!5 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: null, size: 64)
!6 = !DIDerivedType(tag: DW_TAG_typedef, name: "vuint32_t", file: !7, line: 43, baseType: !8)
!7 = !DIFile(filename: "libvsync/vatomic/include/vsync/vtypes.h", directory: "/opt", checksumkind: CSK_MD5, checksum: "0a645497e60a8b001027a35c80aef64e")
!8 = !DIDerivedType(tag: DW_TAG_typedef, name: "uint32_t", file: !9, line: 26, baseType: !10)
!9 = !DIFile(filename: "/usr/aarch64-linux-gnu/include/bits/stdint-uintn.h", directory: "", checksumkind: CSK_MD5, checksum: "006a4d9ce94ea5734db820ef3fdd4790")
!10 = !DIDerivedType(tag: DW_TAG_typedef, name: "__uint32_t", file: !11, line: 42, baseType: !12)
!11 = !DIFile(filename: "/usr/aarch64-linux-gnu/include/bits/types.h", directory: "", checksumkind: CSK_MD5, checksum: "0737a53e1b85eab0e0ba9675962d13f4")
!12 = !DIBasicType(name: "unsigned int", size: 32, encoding: DW_ATE_unsigned)
!13 = !DIDerivedType(tag: DW_TAG_typedef, name: "vuintptr_t", file: !7, line: 45, baseType: !14)
!14 = !DIDerivedType(tag: DW_TAG_typedef, name: "uintptr_t", file: !15, line: 79, baseType: !16)
!15 = !DIFile(filename: "/usr/aarch64-linux-gnu/include/stdint.h", directory: "", checksumkind: CSK_MD5, checksum: "a010b332c1b55b6d664dc31f0502baaf")
!16 = !DIBasicType(name: "unsigned long", size: 64, encoding: DW_ATE_unsigned)
!17 = !{!18, !25, !30, !36, !41, !43, !48, !0, !50, !52, !54, !60, !65, !70, !75, !81, !86, !91, !96, !101, !106}
!18 = !DIGlobalVariableExpression(var: !19, expr: !DIExpression())
!19 = distinct !DIGlobalVariable(scope: null, file: !20, line: 62, type: !21, isLocal: true, isDefinition: true)
!20 = !DIFile(filename: "libvsync/test/spinlock/rec_seqlock.c", directory: "/opt", checksumkind: CSK_MD5, checksum: "84779c2b33cd3a04364228bc6e086e05")
!21 = !DICompositeType(tag: DW_TAG_array_type, baseType: !22, size: 56, elements: !23)
!22 = !DIBasicType(name: "char", size: 8, encoding: DW_ATE_unsigned_char)
!23 = !{!24}
!24 = !DISubrange(count: 7)
!25 = !DIGlobalVariableExpression(var: !26, expr: !DIExpression())
!26 = distinct !DIGlobalVariable(scope: null, file: !20, line: 62, type: !27, isLocal: true, isDefinition: true)
!27 = !DICompositeType(tag: DW_TAG_array_type, baseType: !22, size: 336, elements: !28)
!28 = !{!29}
!29 = !DISubrange(count: 42)
!30 = !DIGlobalVariableExpression(var: !31, expr: !DIExpression())
!31 = distinct !DIGlobalVariable(scope: null, file: !20, line: 62, type: !32, isLocal: true, isDefinition: true)
!32 = !DICompositeType(tag: DW_TAG_array_type, baseType: !33, size: 208, elements: !34)
!33 = !DIDerivedType(tag: DW_TAG_const_type, baseType: !22)
!34 = !{!35}
!35 = !DISubrange(count: 26)
!36 = !DIGlobalVariableExpression(var: !37, expr: !DIExpression())
!37 = distinct !DIGlobalVariable(scope: null, file: !20, line: 63, type: !38, isLocal: true, isDefinition: true)
!38 = !DICompositeType(tag: DW_TAG_array_type, baseType: !22, size: 104, elements: !39)
!39 = !{!40}
!40 = !DISubrange(count: 13)
!41 = !DIGlobalVariableExpression(var: !42, expr: !DIExpression())
!42 = distinct !DIGlobalVariable(scope: null, file: !20, line: 78, type: !21, isLocal: true, isDefinition: true)
!43 = !DIGlobalVariableExpression(var: !44, expr: !DIExpression())
!44 = distinct !DIGlobalVariable(scope: null, file: !20, line: 78, type: !45, isLocal: true, isDefinition: true)
!45 = !DICompositeType(tag: DW_TAG_array_type, baseType: !33, size: 128, elements: !46)
!46 = !{!47}
!47 = !DISubrange(count: 16)
!48 = !DIGlobalVariableExpression(var: !49, expr: !DIExpression())
!49 = distinct !DIGlobalVariable(scope: null, file: !20, line: 79, type: !21, isLocal: true, isDefinition: true)
!50 = !DIGlobalVariableExpression(var: !51, expr: !DIExpression())
!51 = distinct !DIGlobalVariable(name: "g_cs_x", scope: !2, file: !20, line: 29, type: !6, isLocal: false, isDefinition: true)
!52 = !DIGlobalVariableExpression(var: !53, expr: !DIExpression())
!53 = distinct !DIGlobalVariable(name: "g_cs_y", scope: !2, file: !20, line: 30, type: !6, isLocal: false, isDefinition: true)
!54 = !DIGlobalVariableExpression(var: !55, expr: !DIExpression())
!55 = distinct !DIGlobalVariable(scope: null, file: !56, line: 61, type: !57, isLocal: true, isDefinition: true)
!56 = !DIFile(filename: "libvsync/include/vsync/spinlock/rec_seqlock.h", directory: "/opt", checksumkind: CSK_MD5, checksum: "bffaebd8fa2e4419656ae30b0d28801a")
!57 = !DICompositeType(tag: DW_TAG_array_type, baseType: !22, size: 184, elements: !58)
!58 = !{!59}
!59 = !DISubrange(count: 23)
!60 = !DIGlobalVariableExpression(var: !61, expr: !DIExpression())
!61 = distinct !DIGlobalVariable(scope: null, file: !56, line: 61, type: !62, isLocal: true, isDefinition: true)
!62 = !DICompositeType(tag: DW_TAG_array_type, baseType: !22, size: 384, elements: !63)
!63 = !{!64}
!64 = !DISubrange(count: 48)
!65 = !DIGlobalVariableExpression(var: !66, expr: !DIExpression())
!66 = distinct !DIGlobalVariable(scope: null, file: !56, line: 61, type: !67, isLocal: true, isDefinition: true)
!67 = !DICompositeType(tag: DW_TAG_array_type, baseType: !22, size: 408, elements: !68)
!68 = !{!69}
!69 = !DISubrange(count: 51)
!70 = !DIGlobalVariableExpression(var: !71, expr: !DIExpression())
!71 = distinct !DIGlobalVariable(scope: null, file: !56, line: 61, type: !72, isLocal: true, isDefinition: true)
!72 = !DICompositeType(tag: DW_TAG_array_type, baseType: !33, size: 424, elements: !73)
!73 = !{!74}
!74 = !DISubrange(count: 53)
!75 = !DIGlobalVariableExpression(var: !76, expr: !DIExpression())
!76 = distinct !DIGlobalVariable(scope: null, file: !77, line: 54, type: !78, isLocal: true, isDefinition: true)
!77 = !DIFile(filename: "libvsync/include/vsync/spinlock/seqlock.h", directory: "/opt", checksumkind: CSK_MD5, checksum: "e17cc65a7830dd6905be4bcf167f24d7")
!78 = !DICompositeType(tag: DW_TAG_array_type, baseType: !22, size: 168, elements: !79)
!79 = !{!80}
!80 = !DISubrange(count: 21)
!81 = !DIGlobalVariableExpression(var: !82, expr: !DIExpression())
!82 = distinct !DIGlobalVariable(scope: null, file: !77, line: 54, type: !83, isLocal: true, isDefinition: true)
!83 = !DICompositeType(tag: DW_TAG_array_type, baseType: !22, size: 376, elements: !84)
!84 = !{!85}
!85 = !DISubrange(count: 47)
!86 = !DIGlobalVariableExpression(var: !87, expr: !DIExpression())
!87 = distinct !DIGlobalVariable(scope: null, file: !77, line: 54, type: !88, isLocal: true, isDefinition: true)
!88 = !DICompositeType(tag: DW_TAG_array_type, baseType: !33, size: 352, elements: !89)
!89 = !{!90}
!90 = !DISubrange(count: 44)
!91 = !DIGlobalVariableExpression(var: !92, expr: !DIExpression())
!92 = distinct !DIGlobalVariable(scope: null, file: !77, line: 118, type: !93, isLocal: true, isDefinition: true)
!93 = !DICompositeType(tag: DW_TAG_array_type, baseType: !22, size: 216, elements: !94)
!94 = !{!95}
!95 = !DISubrange(count: 27)
!96 = !DIGlobalVariableExpression(var: !97, expr: !DIExpression())
!97 = distinct !DIGlobalVariable(scope: null, file: !77, line: 118, type: !98, isLocal: true, isDefinition: true)
!98 = !DICompositeType(tag: DW_TAG_array_type, baseType: !33, size: 272, elements: !99)
!99 = !{!100}
!100 = !DISubrange(count: 34)
!101 = !DIGlobalVariableExpression(var: !102, expr: !DIExpression())
!102 = distinct !DIGlobalVariable(scope: null, file: !77, line: 156, type: !103, isLocal: true, isDefinition: true)
!103 = !DICompositeType(tag: DW_TAG_array_type, baseType: !22, size: 144, elements: !104)
!104 = !{!105}
!105 = !DISubrange(count: 18)
!106 = !DIGlobalVariableExpression(var: !107, expr: !DIExpression())
!107 = distinct !DIGlobalVariable(scope: null, file: !77, line: 156, type: !108, isLocal: true, isDefinition: true)
!108 = !DICompositeType(tag: DW_TAG_array_type, baseType: !33, size: 368, elements: !109)
!109 = !{!110}
!110 = !DISubrange(count: 46)
!111 = !DIDerivedType(tag: DW_TAG_typedef, name: "rec_seqlock_t", file: !56, line: 61, baseType: !112)
!112 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "rec_seqlock_s", file: !56, line: 61, size: 1024, align: 1024, elements: !113)
!113 = !{!114, !124, !125}
!114 = !DIDerivedType(tag: DW_TAG_member, name: "lock", scope: !112, file: !56, line: 61, baseType: !115, size: 32)
!115 = !DIDerivedType(tag: DW_TAG_typedef, name: "seqlock_t", file: !77, line: 33, baseType: !116)
!116 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "seqlock_s", file: !77, line: 30, size: 32, elements: !117)
!117 = !{!118}
!118 = !DIDerivedType(tag: DW_TAG_member, name: "seqcount", scope: !116, file: !77, line: 32, baseType: !119, size: 32, align: 32)
!119 = !DIDerivedType(tag: DW_TAG_typedef, name: "vatomic32_t", file: !120, line: 35, baseType: !121)
!120 = !DIFile(filename: "libvsync/vatomic/include/vsync/atomic/internal/types.h", directory: "/opt", checksumkind: CSK_MD5, checksum: "4649bfff29481cecec17d9044409fd19")
!121 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "vatomic32_s", file: !120, line: 33, size: 32, align: 32, elements: !122)
!122 = !{!123}
!123 = !DIDerivedType(tag: DW_TAG_member, name: "_v", scope: !121, file: !120, line: 34, baseType: !6, size: 32)
!124 = !DIDerivedType(tag: DW_TAG_member, name: "owner", scope: !112, file: !56, line: 61, baseType: !119, size: 32, align: 32, offset: 32)
!125 = !DIDerivedType(tag: DW_TAG_member, name: "count", scope: !112, file: !56, line: 61, baseType: !6, size: 32, offset: 64)
!126 = !{i32 7, !"Dwarf Version", i32 5}
!127 = !{i32 2, !"Debug Info Version", i32 3}
!128 = !{i32 1, !"wchar_size", i32 4}
!129 = !{i32 8, !"PIC Level", i32 2}
!130 = !{i32 7, !"PIE Level", i32 2}
!131 = !{i32 7, !"uwtable", i32 2}
!132 = !{i32 7, !"frame-pointer", i32 1}
!133 = !{!"Debian clang version 19.1.7 (3+b1)"}
!134 = distinct !DISubprogram(name: "post", scope: !135, file: !135, line: 68, type: !136, scopeLine: 69, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !2)
!135 = !DIFile(filename: "libvsync/test/include/test/boilerplate/reader_writer.h", directory: "/opt", checksumkind: CSK_MD5, checksum: "90c8963b4d7f6f3d010798e5c37e672f")
!136 = !DISubroutineType(types: !137)
!137 = !{null}
!138 = !DILocation(line: 70, column: 1, scope: !134)
!139 = distinct !DISubprogram(name: "check", scope: !135, file: !135, line: 86, type: !136, scopeLine: 87, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !2)
!140 = !DILocation(line: 88, column: 1, scope: !139)
!141 = distinct !DISubprogram(name: "writer_acquire", scope: !135, file: !135, line: 90, type: !142, scopeLine: 91, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !2, retainedNodes: !144)
!142 = !DISubroutineType(types: !143)
!143 = !{null, !6}
!144 = !{}
!145 = !DILocalVariable(name: "tid", arg: 1, scope: !141, file: !135, line: 90, type: !6)
!146 = !DILocation(line: 90, column: 26, scope: !141)
!147 = !DILocation(line: 92, column: 5, scope: !141)
!148 = !DILocation(line: 92, column: 5, scope: !149)
!149 = distinct !DILexicalBlock(scope: !141, file: !135, line: 92, column: 5)
!150 = !DILocation(line: 92, column: 5, scope: !151)
!151 = distinct !DILexicalBlock(scope: !149, file: !135, line: 92, column: 5)
!152 = !DILocation(line: 92, column: 5, scope: !153)
!153 = distinct !DILexicalBlock(scope: !151, file: !135, line: 92, column: 5)
!154 = !DILocation(line: 93, column: 1, scope: !141)
!155 = distinct !DISubprogram(name: "writer_release", scope: !135, file: !135, line: 95, type: !142, scopeLine: 96, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !2, retainedNodes: !144)
!156 = !DILocalVariable(name: "tid", arg: 1, scope: !155, file: !135, line: 95, type: !6)
!157 = !DILocation(line: 95, column: 26, scope: !155)
!158 = !DILocation(line: 97, column: 5, scope: !155)
!159 = !DILocation(line: 97, column: 5, scope: !160)
!160 = distinct !DILexicalBlock(scope: !155, file: !135, line: 97, column: 5)
!161 = !DILocation(line: 97, column: 5, scope: !162)
!162 = distinct !DILexicalBlock(scope: !160, file: !135, line: 97, column: 5)
!163 = !DILocation(line: 97, column: 5, scope: !164)
!164 = distinct !DILexicalBlock(scope: !162, file: !135, line: 97, column: 5)
!165 = !DILocation(line: 98, column: 1, scope: !155)
!166 = distinct !DISubprogram(name: "reader_acquire", scope: !135, file: !135, line: 100, type: !142, scopeLine: 101, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !2, retainedNodes: !144)
!167 = !DILocalVariable(name: "tid", arg: 1, scope: !166, file: !135, line: 100, type: !6)
!168 = !DILocation(line: 100, column: 26, scope: !166)
!169 = !DILocation(line: 102, column: 5, scope: !166)
!170 = !DILocation(line: 102, column: 5, scope: !171)
!171 = distinct !DILexicalBlock(scope: !166, file: !135, line: 102, column: 5)
!172 = !DILocation(line: 102, column: 5, scope: !173)
!173 = distinct !DILexicalBlock(scope: !171, file: !135, line: 102, column: 5)
!174 = !DILocation(line: 102, column: 5, scope: !175)
!175 = distinct !DILexicalBlock(scope: !173, file: !135, line: 102, column: 5)
!176 = !DILocation(line: 103, column: 1, scope: !166)
!177 = distinct !DISubprogram(name: "reader_release", scope: !135, file: !135, line: 105, type: !142, scopeLine: 106, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !2, retainedNodes: !144)
!178 = !DILocalVariable(name: "tid", arg: 1, scope: !177, file: !135, line: 105, type: !6)
!179 = !DILocation(line: 105, column: 26, scope: !177)
!180 = !DILocation(line: 107, column: 5, scope: !177)
!181 = !DILocation(line: 107, column: 5, scope: !182)
!182 = distinct !DILexicalBlock(scope: !177, file: !135, line: 107, column: 5)
!183 = !DILocation(line: 107, column: 5, scope: !184)
!184 = distinct !DILexicalBlock(scope: !182, file: !135, line: 107, column: 5)
!185 = !DILocation(line: 107, column: 5, scope: !186)
!186 = distinct !DILexicalBlock(scope: !184, file: !135, line: 107, column: 5)
!187 = !DILocation(line: 108, column: 1, scope: !177)
!188 = distinct !DISubprogram(name: "main", scope: !135, file: !135, line: 162, type: !189, scopeLine: 163, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !2, retainedNodes: !144)
!189 = !DISubroutineType(types: !190)
!190 = !{!191}
!191 = !DIBasicType(name: "int", size: 32, encoding: DW_ATE_signed)
!192 = !DILocalVariable(name: "t", scope: !188, file: !135, line: 164, type: !193)
!193 = !DICompositeType(tag: DW_TAG_array_type, baseType: !194, size: 256, elements: !196)
!194 = !DIDerivedType(tag: DW_TAG_typedef, name: "pthread_t", file: !195, line: 27, baseType: !16)
!195 = !DIFile(filename: "/usr/aarch64-linux-gnu/include/bits/pthreadtypes.h", directory: "", checksumkind: CSK_MD5, checksum: "8e06fe5d0f3f3d4ee6a7a8929dd2b809")
!196 = !{!197}
!197 = !DISubrange(count: 4)
!198 = !DILocation(line: 164, column: 15, scope: !188)
!199 = !DILocation(line: 171, column: 5, scope: !188)
!200 = !DILocalVariable(name: "i", scope: !201, file: !135, line: 173, type: !13)
!201 = distinct !DILexicalBlock(scope: !188, file: !135, line: 173, column: 5)
!202 = !DILocation(line: 173, column: 21, scope: !201)
!203 = !DILocation(line: 173, column: 10, scope: !201)
!204 = !DILocation(line: 173, column: 28, scope: !205)
!205 = distinct !DILexicalBlock(scope: !201, file: !135, line: 173, column: 5)
!206 = !DILocation(line: 173, column: 30, scope: !205)
!207 = !DILocation(line: 173, column: 5, scope: !201)
!208 = !DILocation(line: 174, column: 33, scope: !209)
!209 = distinct !DILexicalBlock(scope: !205, file: !135, line: 173, column: 47)
!210 = !DILocation(line: 174, column: 31, scope: !209)
!211 = !DILocation(line: 174, column: 56, scope: !209)
!212 = !DILocation(line: 174, column: 48, scope: !209)
!213 = !DILocation(line: 174, column: 15, scope: !209)
!214 = !DILocation(line: 175, column: 5, scope: !209)
!215 = !DILocation(line: 173, column: 43, scope: !205)
!216 = !DILocation(line: 173, column: 5, scope: !205)
!217 = distinct !{!217, !207, !218, !219}
!218 = !DILocation(line: 175, column: 5, scope: !201)
!219 = !{!"llvm.loop.mustprogress"}
!220 = !DILocalVariable(name: "i", scope: !221, file: !135, line: 177, type: !13)
!221 = distinct !DILexicalBlock(scope: !188, file: !135, line: 177, column: 5)
!222 = !DILocation(line: 177, column: 21, scope: !221)
!223 = !DILocation(line: 177, column: 10, scope: !221)
!224 = !DILocation(line: 177, column: 35, scope: !225)
!225 = distinct !DILexicalBlock(scope: !221, file: !135, line: 177, column: 5)
!226 = !DILocation(line: 177, column: 37, scope: !225)
!227 = !DILocation(line: 177, column: 5, scope: !221)
!228 = !DILocation(line: 178, column: 33, scope: !229)
!229 = distinct !DILexicalBlock(scope: !225, file: !135, line: 177, column: 54)
!230 = !DILocation(line: 178, column: 31, scope: !229)
!231 = !DILocation(line: 178, column: 56, scope: !229)
!232 = !DILocation(line: 178, column: 48, scope: !229)
!233 = !DILocation(line: 178, column: 15, scope: !229)
!234 = !DILocation(line: 179, column: 5, scope: !229)
!235 = !DILocation(line: 177, column: 50, scope: !225)
!236 = !DILocation(line: 177, column: 5, scope: !225)
!237 = distinct !{!237, !227, !238, !219}
!238 = !DILocation(line: 179, column: 5, scope: !221)
!239 = !DILocation(line: 181, column: 5, scope: !188)
!240 = !DILocalVariable(name: "i", scope: !241, file: !135, line: 183, type: !13)
!241 = distinct !DILexicalBlock(scope: !188, file: !135, line: 183, column: 5)
!242 = !DILocation(line: 183, column: 21, scope: !241)
!243 = !DILocation(line: 183, column: 10, scope: !241)
!244 = !DILocation(line: 183, column: 28, scope: !245)
!245 = distinct !DILexicalBlock(scope: !241, file: !135, line: 183, column: 5)
!246 = !DILocation(line: 183, column: 30, scope: !245)
!247 = !DILocation(line: 183, column: 5, scope: !241)
!248 = !DILocation(line: 184, column: 30, scope: !249)
!249 = distinct !DILexicalBlock(scope: !245, file: !135, line: 183, column: 47)
!250 = !DILocation(line: 184, column: 28, scope: !249)
!251 = !DILocation(line: 184, column: 15, scope: !249)
!252 = !DILocation(line: 185, column: 5, scope: !249)
!253 = !DILocation(line: 183, column: 43, scope: !245)
!254 = !DILocation(line: 183, column: 5, scope: !245)
!255 = distinct !{!255, !247, !256, !219}
!256 = !DILocation(line: 185, column: 5, scope: !241)
!257 = !DILocation(line: 192, column: 5, scope: !188)
!258 = !DILocation(line: 193, column: 5, scope: !188)
!259 = !DILocation(line: 195, column: 5, scope: !188)
!260 = distinct !DISubprogram(name: "init", scope: !20, file: !20, line: 68, type: !136, scopeLine: 69, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !2)
!261 = !DILocation(line: 70, column: 5, scope: !260)
!262 = !DILocation(line: 71, column: 1, scope: !260)
!263 = distinct !DISubprogram(name: "writer", scope: !135, file: !135, line: 141, type: !264, scopeLine: 142, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2, retainedNodes: !144)
!264 = !DISubroutineType(types: !265)
!265 = !{!5, !5}
!266 = !DILocalVariable(name: "arg", arg: 1, scope: !263, file: !135, line: 141, type: !5)
!267 = !DILocation(line: 141, column: 14, scope: !263)
!268 = !DILocalVariable(name: "tid", scope: !263, file: !135, line: 143, type: !6)
!269 = !DILocation(line: 143, column: 15, scope: !263)
!270 = !DILocation(line: 143, column: 44, scope: !263)
!271 = !DILocation(line: 143, column: 32, scope: !263)
!272 = !DILocation(line: 143, column: 21, scope: !263)
!273 = !DILocation(line: 144, column: 20, scope: !263)
!274 = !DILocation(line: 144, column: 5, scope: !263)
!275 = !DILocation(line: 145, column: 15, scope: !263)
!276 = !DILocation(line: 145, column: 5, scope: !263)
!277 = !DILocation(line: 146, column: 20, scope: !263)
!278 = !DILocation(line: 146, column: 5, scope: !263)
!279 = !DILocation(line: 147, column: 5, scope: !263)
!280 = distinct !DISubprogram(name: "reader", scope: !135, file: !135, line: 151, type: !264, scopeLine: 152, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2, retainedNodes: !144)
!281 = !DILocalVariable(name: "arg", arg: 1, scope: !280, file: !135, line: 151, type: !5)
!282 = !DILocation(line: 151, column: 14, scope: !280)
!283 = !DILocalVariable(name: "tid", scope: !280, file: !135, line: 153, type: !6)
!284 = !DILocation(line: 153, column: 15, scope: !280)
!285 = !DILocation(line: 153, column: 44, scope: !280)
!286 = !DILocation(line: 153, column: 32, scope: !280)
!287 = !DILocation(line: 153, column: 21, scope: !280)
!288 = !DILocation(line: 154, column: 20, scope: !280)
!289 = !DILocation(line: 154, column: 5, scope: !280)
!290 = !DILocation(line: 155, column: 15, scope: !280)
!291 = !DILocation(line: 155, column: 5, scope: !280)
!292 = !DILocation(line: 156, column: 20, scope: !280)
!293 = !DILocation(line: 156, column: 5, scope: !280)
!294 = !DILocation(line: 158, column: 5, scope: !280)
!295 = distinct !DISubprogram(name: "fini", scope: !20, file: !20, line: 74, type: !136, scopeLine: 75, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !2, retainedNodes: !144)
!296 = !DILocalVariable(name: "x", scope: !295, file: !20, line: 76, type: !6)
!297 = !DILocation(line: 76, column: 15, scope: !295)
!298 = !DILocation(line: 76, column: 19, scope: !295)
!299 = !DILocalVariable(name: "y", scope: !295, file: !20, line: 77, type: !6)
!300 = !DILocation(line: 77, column: 15, scope: !295)
!301 = !DILocation(line: 77, column: 19, scope: !295)
!302 = !DILocation(line: 78, column: 5, scope: !303)
!303 = distinct !DILexicalBlock(scope: !304, file: !20, line: 78, column: 5)
!304 = distinct !DILexicalBlock(scope: !295, file: !20, line: 78, column: 5)
!305 = !DILocation(line: 78, column: 5, scope: !304)
!306 = !DILocation(line: 79, column: 5, scope: !307)
!307 = distinct !DILexicalBlock(scope: !308, file: !20, line: 79, column: 5)
!308 = distinct !DILexicalBlock(scope: !295, file: !20, line: 79, column: 5)
!309 = !DILocation(line: 79, column: 5, scope: !308)
!310 = !DILocation(line: 80, column: 5, scope: !295)
!311 = !DILocation(line: 80, column: 5, scope: !312)
!312 = distinct !DILexicalBlock(scope: !295, file: !20, line: 80, column: 5)
!313 = !DILocation(line: 80, column: 5, scope: !314)
!314 = distinct !DILexicalBlock(scope: !312, file: !20, line: 80, column: 5)
!315 = !DILocation(line: 80, column: 5, scope: !316)
!316 = distinct !DILexicalBlock(scope: !314, file: !20, line: 80, column: 5)
!317 = !DILocation(line: 80, column: 5, scope: !318)
!318 = distinct !DILexicalBlock(scope: !316, file: !20, line: 80, column: 5)
!319 = !DILocation(line: 81, column: 1, scope: !295)
!320 = distinct !DISubprogram(name: "writer_cs", scope: !20, file: !20, line: 33, type: !142, scopeLine: 34, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !2, retainedNodes: !144)
!321 = !DILocalVariable(name: "tid", arg: 1, scope: !320, file: !20, line: 33, type: !6)
!322 = !DILocation(line: 33, column: 21, scope: !320)
!323 = !DILocalVariable(name: "i", scope: !320, file: !20, line: 35, type: !324)
!324 = !DIDerivedType(tag: DW_TAG_typedef, name: "vsize_t", file: !7, line: 51, baseType: !325)
!325 = !DIDerivedType(tag: DW_TAG_typedef, name: "size_t", file: !326, line: 18, baseType: !16)
!326 = !DIFile(filename: "/usr/lib/llvm-19/lib/clang/19/include/__stddef_size_t.h", directory: "", checksumkind: CSK_MD5, checksum: "2c44e821a2b1951cde2eb0fb2e656867")
!327 = !DILocation(line: 35, column: 13, scope: !320)
!328 = !DILocation(line: 37, column: 12, scope: !329)
!329 = distinct !DILexicalBlock(scope: !320, file: !20, line: 37, column: 5)
!330 = !DILocation(line: 37, column: 10, scope: !329)
!331 = !DILocation(line: 37, column: 17, scope: !332)
!332 = distinct !DILexicalBlock(scope: !329, file: !20, line: 37, column: 5)
!333 = !DILocation(line: 37, column: 19, scope: !332)
!334 = !DILocation(line: 37, column: 5, scope: !329)
!335 = !DILocation(line: 38, column: 36, scope: !336)
!336 = distinct !DILexicalBlock(scope: !332, file: !20, line: 37, column: 41)
!337 = !DILocation(line: 38, column: 9, scope: !336)
!338 = !DILocation(line: 39, column: 5, scope: !336)
!339 = !DILocation(line: 37, column: 37, scope: !332)
!340 = !DILocation(line: 37, column: 5, scope: !332)
!341 = distinct !{!341, !334, !342, !219}
!342 = !DILocation(line: 39, column: 5, scope: !329)
!343 = !DILocation(line: 40, column: 11, scope: !320)
!344 = !DILocation(line: 41, column: 11, scope: !320)
!345 = !DILocation(line: 43, column: 12, scope: !346)
!346 = distinct !DILexicalBlock(scope: !320, file: !20, line: 43, column: 5)
!347 = !DILocation(line: 43, column: 10, scope: !346)
!348 = !DILocation(line: 43, column: 17, scope: !349)
!349 = distinct !DILexicalBlock(scope: !346, file: !20, line: 43, column: 5)
!350 = !DILocation(line: 43, column: 19, scope: !349)
!351 = !DILocation(line: 43, column: 5, scope: !346)
!352 = !DILocation(line: 44, column: 9, scope: !353)
!353 = distinct !DILexicalBlock(scope: !349, file: !20, line: 43, column: 41)
!354 = !DILocation(line: 45, column: 5, scope: !353)
!355 = !DILocation(line: 43, column: 37, scope: !349)
!356 = !DILocation(line: 43, column: 5, scope: !349)
!357 = distinct !{!357, !351, !358, !219}
!358 = !DILocation(line: 45, column: 5, scope: !346)
!359 = !DILocation(line: 46, column: 1, scope: !320)
!360 = distinct !DISubprogram(name: "rec_seqlock_acquire", scope: !56, file: !56, line: 61, type: !361, scopeLine: 61, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2, retainedNodes: !144)
!361 = !DISubroutineType(types: !362)
!362 = !{null, !363, !6}
!363 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !111, size: 64)
!364 = !DILocalVariable(name: "l", arg: 1, scope: !360, file: !56, line: 61, type: !363)
!365 = !DILocation(line: 61, column: 1, scope: !360)
!366 = !DILocalVariable(name: "id", arg: 2, scope: !360, file: !56, line: 61, type: !6)
!367 = !DILocation(line: 61, column: 1, scope: !368)
!368 = distinct !DILexicalBlock(scope: !369, file: !56, line: 61, column: 1)
!369 = distinct !DILexicalBlock(scope: !360, file: !56, line: 61, column: 1)
!370 = !DILocation(line: 61, column: 1, scope: !369)
!371 = !DILocation(line: 61, column: 1, scope: !372)
!372 = distinct !DILexicalBlock(scope: !360, file: !56, line: 61, column: 1)
!373 = !DILocation(line: 61, column: 1, scope: !374)
!374 = distinct !DILexicalBlock(scope: !372, file: !56, line: 61, column: 1)
!375 = distinct !DISubprogram(name: "rec_seqlock_release", scope: !56, file: !56, line: 61, type: !376, scopeLine: 61, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2, retainedNodes: !144)
!376 = !DISubroutineType(types: !377)
!377 = !{null, !363}
!378 = !DILocalVariable(name: "l", arg: 1, scope: !375, file: !56, line: 61, type: !363)
!379 = !DILocation(line: 61, column: 1, scope: !375)
!380 = !DILocation(line: 61, column: 1, scope: !381)
!381 = distinct !DILexicalBlock(scope: !375, file: !56, line: 61, column: 1)
!382 = !DILocation(line: 61, column: 1, scope: !383)
!383 = distinct !DILexicalBlock(scope: !381, file: !56, line: 61, column: 1)
!384 = !DILocation(line: 61, column: 1, scope: !385)
!385 = distinct !DILexicalBlock(scope: !381, file: !56, line: 61, column: 1)
!386 = distinct !DISubprogram(name: "reader_cs", scope: !20, file: !20, line: 49, type: !142, scopeLine: 50, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !2, retainedNodes: !144)
!387 = !DILocalVariable(name: "tid", arg: 1, scope: !386, file: !20, line: 49, type: !6)
!388 = !DILocation(line: 49, column: 21, scope: !386)
!389 = !DILocalVariable(name: "a", scope: !386, file: !20, line: 51, type: !6)
!390 = !DILocation(line: 51, column: 15, scope: !386)
!391 = !DILocalVariable(name: "b", scope: !386, file: !20, line: 52, type: !6)
!392 = !DILocation(line: 52, column: 15, scope: !386)
!393 = !DILocalVariable(name: "s", scope: !386, file: !20, line: 53, type: !394)
!394 = !DIDerivedType(tag: DW_TAG_typedef, name: "seqvalue_t", file: !77, line: 28, baseType: !6)
!395 = !DILocation(line: 53, column: 16, scope: !386)
!396 = !DILocation(line: 55, column: 5, scope: !386)
!397 = !DILocation(line: 56, column: 13, scope: !398)
!398 = distinct !DILexicalBlock(scope: !386, file: !20, line: 55, column: 14)
!399 = !DILocation(line: 56, column: 11, scope: !398)
!400 = !DILocation(line: 57, column: 13, scope: !398)
!401 = !DILocation(line: 57, column: 11, scope: !398)
!402 = !DILocation(line: 58, column: 13, scope: !398)
!403 = !DILocation(line: 58, column: 11, scope: !398)
!404 = !DILocation(line: 59, column: 5, scope: !398)
!405 = !DILocation(line: 60, column: 5, scope: !386)
!406 = distinct !{!406, !396, !405, !219}
!407 = !DILocation(line: 62, column: 5, scope: !408)
!408 = distinct !DILexicalBlock(scope: !409, file: !20, line: 62, column: 5)
!409 = distinct !DILexicalBlock(scope: !386, file: !20, line: 62, column: 5)
!410 = !DILocation(line: 62, column: 5, scope: !409)
!411 = !DILocation(line: 63, column: 5, scope: !412)
!412 = distinct !DILexicalBlock(scope: !413, file: !20, line: 63, column: 5)
!413 = distinct !DILexicalBlock(scope: !386, file: !20, line: 63, column: 5)
!414 = !DILocation(line: 63, column: 5, scope: !413)
!415 = !DILocation(line: 64, column: 5, scope: !386)
!416 = !DILocation(line: 64, column: 5, scope: !417)
!417 = distinct !DILexicalBlock(scope: !386, file: !20, line: 64, column: 5)
!418 = !DILocation(line: 64, column: 5, scope: !419)
!419 = distinct !DILexicalBlock(scope: !417, file: !20, line: 64, column: 5)
!420 = !DILocation(line: 64, column: 5, scope: !421)
!421 = distinct !DILexicalBlock(scope: !419, file: !20, line: 64, column: 5)
!422 = !DILocation(line: 64, column: 5, scope: !423)
!423 = distinct !DILexicalBlock(scope: !421, file: !20, line: 64, column: 5)
!424 = !DILocation(line: 64, column: 5, scope: !425)
!425 = distinct !DILexicalBlock(scope: !423, file: !20, line: 64, column: 5)
!426 = !DILocation(line: 65, column: 1, scope: !386)
!427 = distinct !DISubprogram(name: "rec_seqlock_rbegin", scope: !56, file: !56, line: 81, type: !428, scopeLine: 82, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2, retainedNodes: !144)
!428 = !DISubroutineType(types: !429)
!429 = !{!394, !363}
!430 = !DILocalVariable(name: "l", arg: 1, scope: !427, file: !56, line: 81, type: !363)
!431 = !DILocation(line: 81, column: 35, scope: !427)
!432 = !DILocation(line: 83, column: 28, scope: !427)
!433 = !DILocation(line: 83, column: 31, scope: !427)
!434 = !DILocation(line: 83, column: 12, scope: !427)
!435 = !DILocation(line: 83, column: 5, scope: !427)
!436 = distinct !DISubprogram(name: "rec_seqlock_rend", scope: !56, file: !56, line: 101, type: !437, scopeLine: 102, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2, retainedNodes: !144)
!437 = !DISubroutineType(types: !438)
!438 = !{!439, !363, !394}
!439 = !DIDerivedType(tag: DW_TAG_typedef, name: "vbool_t", file: !7, line: 52, baseType: !440)
!440 = !DIBasicType(name: "_Bool", size: 8, encoding: DW_ATE_boolean)
!441 = !DILocalVariable(name: "l", arg: 1, scope: !436, file: !56, line: 101, type: !363)
!442 = !DILocation(line: 101, column: 33, scope: !436)
!443 = !DILocalVariable(name: "sv", arg: 2, scope: !436, file: !56, line: 101, type: !394)
!444 = !DILocation(line: 101, column: 47, scope: !436)
!445 = !DILocation(line: 103, column: 26, scope: !436)
!446 = !DILocation(line: 103, column: 29, scope: !436)
!447 = !DILocation(line: 103, column: 35, scope: !436)
!448 = !DILocation(line: 103, column: 12, scope: !436)
!449 = !DILocation(line: 103, column: 5, scope: !436)
!450 = distinct !DISubprogram(name: "rec_seqlock_init", scope: !56, file: !56, line: 61, type: !376, scopeLine: 61, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2, retainedNodes: !144)
!451 = !DILocalVariable(name: "l", arg: 1, scope: !450, file: !56, line: 61, type: !363)
!452 = !DILocation(line: 61, column: 1, scope: !450)
!453 = distinct !DISubprogram(name: "vatomic32_read_rlx", scope: !454, file: !454, line: 102, type: !455, scopeLine: 103, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2, retainedNodes: !144)
!454 = !DIFile(filename: "libvsync/vatomic/include/vsync/atomic/internal/arm64.h", directory: "/opt", checksumkind: CSK_MD5, checksum: "fdf32aac19644e8cdd66098661af228a")
!455 = !DISubroutineType(types: !456)
!456 = !{!6, !457}
!457 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !458, size: 64)
!458 = !DIDerivedType(tag: DW_TAG_const_type, baseType: !119)
!459 = !DILocalVariable(name: "a", arg: 1, scope: !453, file: !454, line: 102, type: !457)
!460 = !DILocation(line: 102, column: 39, scope: !453)
!461 = !DILocalVariable(name: "val", scope: !453, file: !454, line: 104, type: !6)
!462 = !DILocation(line: 104, column: 15, scope: !453)
!463 = !DILocation(line: 107, column: 32, scope: !453)
!464 = !DILocation(line: 107, column: 35, scope: !453)
!465 = !DILocation(line: 105, column: 5, scope: !453)
!466 = !{i64 395056}
!467 = !DILocation(line: 109, column: 12, scope: !453)
!468 = !DILocation(line: 109, column: 5, scope: !453)
!469 = distinct !DISubprogram(name: "seqlock_acquire", scope: !77, file: !77, line: 81, type: !470, scopeLine: 82, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2, retainedNodes: !144)
!470 = !DISubroutineType(types: !471)
!471 = !{null, !472}
!472 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !115, size: 64)
!473 = !DILocalVariable(name: "seq", arg: 1, scope: !469, file: !77, line: 81, type: !472)
!474 = !DILocation(line: 81, column: 28, scope: !469)
!475 = !DILocalVariable(name: "count", scope: !469, file: !77, line: 83, type: !394)
!476 = !DILocation(line: 83, column: 16, scope: !469)
!477 = !DILocalVariable(name: "o_count", scope: !469, file: !77, line: 84, type: !394)
!478 = !DILocation(line: 84, column: 16, scope: !469)
!479 = !DILocation(line: 86, column: 5, scope: !469)
!480 = !DILocation(line: 88, column: 37, scope: !481)
!481 = distinct !DILexicalBlock(scope: !469, file: !77, line: 86, column: 8)
!482 = !DILocation(line: 88, column: 17, scope: !481)
!483 = !DILocation(line: 88, column: 15, scope: !481)
!484 = !DILocation(line: 91, column: 42, scope: !481)
!485 = !DILocation(line: 91, column: 47, scope: !481)
!486 = !DILocation(line: 91, column: 57, scope: !481)
!487 = !DILocation(line: 91, column: 64, scope: !481)
!488 = !DILocation(line: 91, column: 70, scope: !481)
!489 = !DILocation(line: 91, column: 19, scope: !481)
!490 = !DILocation(line: 91, column: 17, scope: !481)
!491 = !DILocation(line: 94, column: 13, scope: !492)
!492 = distinct !DILexicalBlock(scope: !481, file: !77, line: 94, column: 13)
!493 = !DILocation(line: 94, column: 24, scope: !492)
!494 = !DILocation(line: 94, column: 21, scope: !492)
!495 = !DILocation(line: 94, column: 13, scope: !481)
!496 = !DILocation(line: 95, column: 13, scope: !497)
!497 = distinct !DILexicalBlock(scope: !492, file: !77, line: 94, column: 31)
!498 = !DILocation(line: 97, column: 5, scope: !481)
!499 = distinct !{!499, !479, !500}
!500 = !DILocation(line: 97, column: 18, scope: !469)
!501 = !DILocation(line: 99, column: 5, scope: !469)
!502 = !DILocation(line: 100, column: 1, scope: !469)
!503 = distinct !DISubprogram(name: "vatomic32_write_rlx", scope: !454, file: !454, line: 242, type: !504, scopeLine: 243, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2, retainedNodes: !144)
!504 = !DISubroutineType(types: !505)
!505 = !{null, !506, !6}
!506 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !119, size: 64)
!507 = !DILocalVariable(name: "a", arg: 1, scope: !503, file: !454, line: 242, type: !506)
!508 = !DILocation(line: 242, column: 34, scope: !503)
!509 = !DILocalVariable(name: "v", arg: 2, scope: !503, file: !454, line: 242, type: !6)
!510 = !DILocation(line: 242, column: 47, scope: !503)
!511 = !DILocation(line: 246, column: 32, scope: !503)
!512 = !DILocation(line: 246, column: 44, scope: !503)
!513 = !DILocation(line: 246, column: 47, scope: !503)
!514 = !DILocation(line: 244, column: 5, scope: !503)
!515 = !{i64 399440}
!516 = !DILocation(line: 248, column: 1, scope: !503)
!517 = distinct !DISubprogram(name: "_seqlock_await_even", scope: !77, file: !77, line: 48, type: !518, scopeLine: 49, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2, retainedNodes: !144)
!518 = !DISubroutineType(types: !519)
!519 = !{!394, !472}
!520 = !DILocalVariable(name: "seq", arg: 1, scope: !517, file: !77, line: 48, type: !472)
!521 = !DILocation(line: 48, column: 32, scope: !517)
!522 = !DILocalVariable(name: "count", scope: !517, file: !77, line: 50, type: !394)
!523 = !DILocation(line: 50, column: 16, scope: !517)
!524 = !DILocation(line: 50, column: 44, scope: !517)
!525 = !DILocation(line: 50, column: 49, scope: !517)
!526 = !DILocation(line: 50, column: 24, scope: !517)
!527 = !DILocation(line: 51, column: 5, scope: !517)
!528 = !DILocation(line: 51, column: 12, scope: !517)
!529 = !DILocation(line: 52, column: 42, scope: !530)
!530 = distinct !DILexicalBlock(scope: !517, file: !77, line: 51, column: 28)
!531 = !DILocation(line: 52, column: 47, scope: !530)
!532 = !DILocation(line: 52, column: 57, scope: !530)
!533 = !DILocation(line: 52, column: 17, scope: !530)
!534 = !DILocation(line: 52, column: 15, scope: !530)
!535 = distinct !{!535, !527, !536, !219}
!536 = !DILocation(line: 53, column: 5, scope: !517)
!537 = !DILocation(line: 54, column: 5, scope: !538)
!538 = distinct !DILexicalBlock(scope: !539, file: !77, line: 54, column: 5)
!539 = distinct !DILexicalBlock(scope: !517, file: !77, line: 54, column: 5)
!540 = !DILocation(line: 54, column: 5, scope: !539)
!541 = !DILocation(line: 55, column: 12, scope: !517)
!542 = !DILocation(line: 55, column: 5, scope: !517)
!543 = distinct !DISubprogram(name: "vatomic32_cmpxchg_acq", scope: !544, file: !544, line: 312, type: !545, scopeLine: 313, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2, retainedNodes: !144)
!544 = !DIFile(filename: "libvsync/vatomic/include/vsync/atomic/internal/arm64_llsc.h", directory: "/opt", checksumkind: CSK_MD5, checksum: "454687bdc8d75c64732d9fde9a8a30a0")
!545 = !DISubroutineType(types: !546)
!546 = !{!6, !506, !6, !6}
!547 = !DILocalVariable(name: "a", arg: 1, scope: !543, file: !544, line: 312, type: !506)
!548 = !DILocation(line: 312, column: 36, scope: !543)
!549 = !DILocalVariable(name: "e", arg: 2, scope: !543, file: !544, line: 312, type: !6)
!550 = !DILocation(line: 312, column: 49, scope: !543)
!551 = !DILocalVariable(name: "v", arg: 3, scope: !543, file: !544, line: 312, type: !6)
!552 = !DILocation(line: 312, column: 62, scope: !543)
!553 = !DILocalVariable(name: "oldv", scope: !543, file: !544, line: 314, type: !6)
!554 = !DILocation(line: 314, column: 15, scope: !543)
!555 = !DILocalVariable(name: "tmp", scope: !543, file: !544, line: 315, type: !6)
!556 = !DILocation(line: 315, column: 15, scope: !543)
!557 = !DILocation(line: 326, column: 22, scope: !543)
!558 = !DILocation(line: 326, column: 36, scope: !543)
!559 = !DILocation(line: 326, column: 48, scope: !543)
!560 = !DILocation(line: 326, column: 51, scope: !543)
!561 = !DILocation(line: 316, column: 5, scope: !543)
!562 = !{i64 459961, i64 459995, i64 460010, i64 460043, i64 460077, i64 460097, i64 460139, i64 460168}
!563 = !DILocation(line: 328, column: 12, scope: !543)
!564 = !DILocation(line: 328, column: 5, scope: !543)
!565 = distinct !DISubprogram(name: "vatomic_fence_rel", scope: !454, file: !454, line: 51, type: !136, scopeLine: 52, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2)
!566 = !DILocation(line: 53, column: 5, scope: !565)
!567 = !{i64 393517}
!568 = !DILocation(line: 54, column: 1, scope: !565)
!569 = distinct !DISubprogram(name: "vatomic32_read_acq", scope: !454, file: !454, line: 86, type: !455, scopeLine: 87, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2, retainedNodes: !144)
!570 = !DILocalVariable(name: "a", arg: 1, scope: !569, file: !454, line: 86, type: !457)
!571 = !DILocation(line: 86, column: 39, scope: !569)
!572 = !DILocalVariable(name: "val", scope: !569, file: !454, line: 88, type: !6)
!573 = !DILocation(line: 88, column: 15, scope: !569)
!574 = !DILocation(line: 91, column: 32, scope: !569)
!575 = !DILocation(line: 91, column: 35, scope: !569)
!576 = !DILocation(line: 89, column: 5, scope: !569)
!577 = !{i64 394554}
!578 = !DILocation(line: 93, column: 12, scope: !569)
!579 = !DILocation(line: 93, column: 5, scope: !569)
!580 = distinct !DISubprogram(name: "vatomic32_await_neq_acq", scope: !454, file: !454, line: 664, type: !581, scopeLine: 665, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2, retainedNodes: !144)
!581 = !DISubroutineType(types: !582)
!582 = !{!6, !457, !6}
!583 = !DILocalVariable(name: "a", arg: 1, scope: !580, file: !454, line: 664, type: !457)
!584 = !DILocation(line: 664, column: 44, scope: !580)
!585 = !DILocalVariable(name: "v", arg: 2, scope: !580, file: !454, line: 664, type: !6)
!586 = !DILocation(line: 664, column: 57, scope: !580)
!587 = !DILocalVariable(name: "val", scope: !580, file: !454, line: 666, type: !6)
!588 = !DILocation(line: 666, column: 15, scope: !580)
!589 = !DILocation(line: 680, column: 21, scope: !580)
!590 = !DILocation(line: 680, column: 33, scope: !580)
!591 = !DILocation(line: 680, column: 36, scope: !580)
!592 = !DILocation(line: 667, column: 5, scope: !580)
!593 = !{i64 411094, i64 411126, i64 411159, i64 411179, i64 411196, i64 411217, i64 411232, i64 411248, i64 411280, i64 411314, i64 411334}
!594 = !DILocation(line: 682, column: 12, scope: !580)
!595 = !DILocation(line: 682, column: 5, scope: !580)
!596 = distinct !DISubprogram(name: "seqlock_release", scope: !77, file: !77, line: 113, type: !470, scopeLine: 114, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2, retainedNodes: !144)
!597 = !DILocalVariable(name: "seq", arg: 1, scope: !596, file: !77, line: 113, type: !472)
!598 = !DILocation(line: 113, column: 28, scope: !596)
!599 = !DILocalVariable(name: "cur_val", scope: !596, file: !77, line: 117, type: !394)
!600 = !DILocation(line: 117, column: 16, scope: !596)
!601 = !DILocation(line: 117, column: 46, scope: !596)
!602 = !DILocation(line: 117, column: 51, scope: !596)
!603 = !DILocation(line: 117, column: 26, scope: !596)
!604 = !DILocation(line: 118, column: 5, scope: !605)
!605 = distinct !DILexicalBlock(scope: !606, file: !77, line: 118, column: 5)
!606 = distinct !DILexicalBlock(scope: !596, file: !77, line: 118, column: 5)
!607 = !DILocation(line: 118, column: 5, scope: !606)
!608 = !DILocation(line: 119, column: 26, scope: !596)
!609 = !DILocation(line: 119, column: 31, scope: !596)
!610 = !DILocation(line: 119, column: 41, scope: !596)
!611 = !DILocation(line: 119, column: 49, scope: !596)
!612 = !DILocation(line: 119, column: 5, scope: !596)
!613 = !DILocation(line: 122, column: 1, scope: !596)
!614 = distinct !DISubprogram(name: "vatomic32_write_rel", scope: !454, file: !454, line: 228, type: !504, scopeLine: 229, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2, retainedNodes: !144)
!615 = !DILocalVariable(name: "a", arg: 1, scope: !614, file: !454, line: 228, type: !506)
!616 = !DILocation(line: 228, column: 34, scope: !614)
!617 = !DILocalVariable(name: "v", arg: 2, scope: !614, file: !454, line: 228, type: !6)
!618 = !DILocation(line: 228, column: 47, scope: !614)
!619 = !DILocation(line: 232, column: 32, scope: !614)
!620 = !DILocation(line: 232, column: 44, scope: !614)
!621 = !DILocation(line: 232, column: 47, scope: !614)
!622 = !DILocation(line: 230, column: 5, scope: !614)
!623 = !{i64 398970}
!624 = !DILocation(line: 234, column: 1, scope: !614)
!625 = distinct !DISubprogram(name: "seqlock_rbegin", scope: !77, file: !77, line: 137, type: !518, scopeLine: 138, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2, retainedNodes: !144)
!626 = !DILocalVariable(name: "seq", arg: 1, scope: !625, file: !77, line: 137, type: !472)
!627 = !DILocation(line: 137, column: 27, scope: !625)
!628 = !DILocation(line: 139, column: 32, scope: !625)
!629 = !DILocation(line: 139, column: 12, scope: !625)
!630 = !DILocation(line: 139, column: 5, scope: !625)
!631 = distinct !DISubprogram(name: "seqlock_rend", scope: !77, file: !77, line: 154, type: !632, scopeLine: 155, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2, retainedNodes: !144)
!632 = !DISubroutineType(types: !633)
!633 = !{!439, !472, !394}
!634 = !DILocalVariable(name: "seq", arg: 1, scope: !631, file: !77, line: 154, type: !472)
!635 = !DILocation(line: 154, column: 25, scope: !631)
!636 = !DILocalVariable(name: "sv", arg: 2, scope: !631, file: !77, line: 154, type: !394)
!637 = !DILocation(line: 154, column: 41, scope: !631)
!638 = !DILocation(line: 156, column: 5, scope: !639)
!639 = distinct !DILexicalBlock(scope: !640, file: !77, line: 156, column: 5)
!640 = distinct !DILexicalBlock(scope: !631, file: !77, line: 156, column: 5)
!641 = !DILocation(line: 156, column: 5, scope: !640)
!642 = !DILocation(line: 157, column: 5, scope: !631)
!643 = !DILocation(line: 160, column: 32, scope: !631)
!644 = !DILocation(line: 160, column: 37, scope: !631)
!645 = !DILocation(line: 160, column: 12, scope: !631)
!646 = !DILocation(line: 160, column: 50, scope: !631)
!647 = !DILocation(line: 160, column: 47, scope: !631)
!648 = !DILocation(line: 160, column: 5, scope: !631)
!649 = distinct !DISubprogram(name: "vatomic_fence_acq", scope: !454, file: !454, line: 43, type: !136, scopeLine: 44, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2)
!650 = !DILocation(line: 45, column: 5, scope: !649)
!651 = !{i64 393359}
!652 = !DILocation(line: 46, column: 1, scope: !649)
!653 = distinct !DISubprogram(name: "seqlock_init", scope: !77, file: !77, line: 65, type: !470, scopeLine: 66, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2, retainedNodes: !144)
!654 = !DILocalVariable(name: "seq", arg: 1, scope: !653, file: !77, line: 65, type: !472)
!655 = !DILocation(line: 65, column: 25, scope: !653)
!656 = !DILocation(line: 67, column: 26, scope: !653)
!657 = !DILocation(line: 67, column: 31, scope: !653)
!658 = !DILocation(line: 67, column: 5, scope: !653)
!659 = !DILocation(line: 68, column: 1, scope: !653)
!660 = distinct !DISubprogram(name: "vatomic32_init", scope: !661, file: !661, line: 4190, type: !504, scopeLine: 4191, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2, retainedNodes: !144)
!661 = !DIFile(filename: "libvsync/vatomic/include/vsync/atomic/internal/fallback.h", directory: "/opt", checksumkind: CSK_MD5, checksum: "ff273838f95062d7181b3cf355a65f2b")
!662 = !DILocalVariable(name: "a", arg: 1, scope: !660, file: !661, line: 4190, type: !506)
!663 = !DILocation(line: 4190, column: 29, scope: !660)
!664 = !DILocalVariable(name: "v", arg: 2, scope: !660, file: !661, line: 4190, type: !6)
!665 = !DILocation(line: 4190, column: 42, scope: !660)
!666 = !DILocation(line: 4192, column: 21, scope: !660)
!667 = !DILocation(line: 4192, column: 24, scope: !660)
!668 = !DILocation(line: 4192, column: 5, scope: !660)
!669 = !DILocation(line: 4193, column: 1, scope: !660)
!670 = distinct !DISubprogram(name: "vatomic32_write", scope: !454, file: !454, line: 214, type: !504, scopeLine: 215, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2, retainedNodes: !144)
!671 = !DILocalVariable(name: "a", arg: 1, scope: !670, file: !454, line: 214, type: !506)
!672 = !DILocation(line: 214, column: 30, scope: !670)
!673 = !DILocalVariable(name: "v", arg: 2, scope: !670, file: !454, line: 214, type: !6)
!674 = !DILocation(line: 214, column: 43, scope: !670)
!675 = !DILocation(line: 218, column: 32, scope: !670)
!676 = !DILocation(line: 218, column: 44, scope: !670)
!677 = !DILocation(line: 218, column: 47, scope: !670)
!678 = !DILocation(line: 216, column: 5, scope: !670)
!679 = !{i64 398500}
!680 = !DILocation(line: 220, column: 1, scope: !670)
