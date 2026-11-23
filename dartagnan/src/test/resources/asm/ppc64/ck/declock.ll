; ModuleID = 'benchmarks/ck/declock.c'
source_filename = "benchmarks/ck/declock.c"
target datalayout = "e-m:e-Fn32-i64:64-n32:64-S128-v256:256:256-v512:512:512"
target triple = "powerpc64le-unknown-linux-gnu"

%struct.ck_spinlock_dec = type { i32 }

@x = dso_local global i32 0, align 4, !dbg !0
@y = dso_local global i32 0, align 4, !dbg !17
@lock = dso_local global %struct.ck_spinlock_dec zeroinitializer, align 4, !dbg !37
@.str = private unnamed_addr constant [31 x i8] c"x == NTHREADS && y == NTHREADS\00", align 1, !dbg !20
@.str.1 = private unnamed_addr constant [24 x i8] c"benchmarks/ck/declock.c\00", align 1, !dbg !26
@__PRETTY_FUNCTION__.main = private unnamed_addr constant [11 x i8] c"int main()\00", align 1, !dbg !31
@nodes = dso_local global ptr null, align 8, !dbg !44

; Function Attrs: noinline nounwind optnone uwtable
define dso_local ptr @run(ptr noundef %0) #0 !dbg !55 {
  %2 = alloca ptr, align 8
  %3 = alloca i64, align 8
  %4 = alloca i8, align 1
  store ptr %0, ptr %2, align 8
    #dbg_declare(ptr %2, !59, !DIExpression(), !60)
    #dbg_declare(ptr %3, !61, !DIExpression(), !62)
  %5 = load ptr, ptr %2, align 8, !dbg !63
  %6 = ptrtoint ptr %5 to i64, !dbg !64
  store i64 %6, ptr %3, align 8, !dbg !62
  %7 = load i64, ptr %3, align 8, !dbg !65
  %8 = icmp eq i64 %7, 1, !dbg !67
  br i1 %8, label %9, label %15, !dbg !68

9:                                                ; preds = %1
    #dbg_declare(ptr %4, !69, !DIExpression(), !72)
  %10 = call zeroext i1 @ck_spinlock_dec_trylock(ptr noundef @lock), !dbg !73
  %11 = zext i1 %10 to i8, !dbg !72
  store i8 %11, ptr %4, align 1, !dbg !72
  %12 = load i8, ptr %4, align 1, !dbg !74
  %13 = trunc i8 %12 to i1, !dbg !74
  %14 = zext i1 %13 to i32, !dbg !74
  call void @__VERIFIER_assume(i32 noundef signext %14), !dbg !75
  br label %16, !dbg !76

15:                                               ; preds = %1
  call void @ck_spinlock_dec_lock(ptr noundef @lock), !dbg !77
  br label %16

16:                                               ; preds = %15, %9
  %17 = load i32, ptr @x, align 4, !dbg !79
  %18 = add nsw i32 %17, 1, !dbg !79
  store i32 %18, ptr @x, align 4, !dbg !79
  %19 = load i32, ptr @y, align 4, !dbg !80
  %20 = add nsw i32 %19, 1, !dbg !80
  store i32 %20, ptr @y, align 4, !dbg !80
  call void @ck_spinlock_dec_unlock(ptr noundef @lock), !dbg !81
  ret ptr null, !dbg !82
}

; Function Attrs: noinline nounwind optnone uwtable
define internal zeroext i1 @ck_spinlock_dec_trylock(ptr noundef %0) #0 !dbg !83 {
  %2 = alloca ptr, align 8
  %3 = alloca i32, align 4
  store ptr %0, ptr %2, align 8
    #dbg_declare(ptr %2, !87, !DIExpression(), !88)
    #dbg_declare(ptr %3, !89, !DIExpression(), !90)
  %4 = load ptr, ptr %2, align 8, !dbg !91
  %5 = getelementptr inbounds %struct.ck_spinlock_dec, ptr %4, i32 0, i32 0, !dbg !92
  %6 = call zeroext i32 @ck_pr_fas_uint(ptr noundef %5, i32 noundef zeroext 0), !dbg !93
  store i32 %6, ptr %3, align 4, !dbg !94
  call void @ck_pr_fence_lock(), !dbg !95
  %7 = load i32, ptr %3, align 4, !dbg !96
  %8 = icmp eq i32 %7, 1, !dbg !97
  ret i1 %8, !dbg !98
}

declare void @__VERIFIER_assume(i32 noundef signext) #1

; Function Attrs: noinline nounwind optnone uwtable
define internal void @ck_spinlock_dec_lock(ptr noundef %0) #0 !dbg !99 {
  %2 = alloca ptr, align 8
  %3 = alloca i8, align 1
  store ptr %0, ptr %2, align 8
    #dbg_declare(ptr %2, !102, !DIExpression(), !103)
    #dbg_declare(ptr %3, !104, !DIExpression(), !105)
  br label %4, !dbg !106

4:                                                ; preds = %19, %1
  %5 = load ptr, ptr %2, align 8, !dbg !107
  %6 = getelementptr inbounds %struct.ck_spinlock_dec, ptr %5, i32 0, i32 0, !dbg !111
  call void @ck_pr_dec_uint_zero(ptr noundef %6, ptr noundef %3), !dbg !112
  %7 = load i8, ptr %3, align 1, !dbg !113
  %8 = trunc i8 %7 to i1, !dbg !113
  %9 = zext i1 %8 to i32, !dbg !113
  %10 = icmp eq i32 %9, 1, !dbg !115
  br i1 %10, label %11, label %12, !dbg !116

11:                                               ; preds = %4
  br label %20, !dbg !117

12:                                               ; preds = %4
  br label %13, !dbg !118

13:                                               ; preds = %18, %12
  %14 = load ptr, ptr %2, align 8, !dbg !119
  %15 = getelementptr inbounds %struct.ck_spinlock_dec, ptr %14, i32 0, i32 0, !dbg !119
  %16 = call zeroext i32 @ck_pr_md_load_uint(ptr noundef %15), !dbg !119
  %17 = icmp ne i32 %16, 1, !dbg !120
  br i1 %17, label %18, label %19, !dbg !118

18:                                               ; preds = %13
  call void @ck_pr_stall(), !dbg !121
  br label %13, !dbg !118, !llvm.loop !122

19:                                               ; preds = %13
  br label %4, !dbg !125, !llvm.loop !126

20:                                               ; preds = %11
  call void @ck_pr_fence_lock(), !dbg !129
  ret void, !dbg !130
}

; Function Attrs: noinline nounwind optnone uwtable
define internal void @ck_spinlock_dec_unlock(ptr noundef %0) #0 !dbg !131 {
  %2 = alloca ptr, align 8
  store ptr %0, ptr %2, align 8
    #dbg_declare(ptr %2, !132, !DIExpression(), !133)
  call void @ck_pr_fence_unlock(), !dbg !134
  %3 = load ptr, ptr %2, align 8, !dbg !135
  %4 = getelementptr inbounds %struct.ck_spinlock_dec, ptr %3, i32 0, i32 0, !dbg !135
  call void @ck_pr_md_store_uint(ptr noundef %4, i32 noundef zeroext 1), !dbg !135
  ret void, !dbg !136
}

; Function Attrs: noinline nounwind optnone uwtable
define dso_local signext i32 @main() #0 !dbg !137 {
  %1 = alloca i32, align 4
  %2 = alloca [2 x i64], align 8
  %3 = alloca i32, align 4
  store i32 0, ptr %1, align 4
    #dbg_declare(ptr %2, !140, !DIExpression(), !146)
    #dbg_declare(ptr %3, !147, !DIExpression(), !148)
  call void @ck_spinlock_dec_init(ptr noundef @lock), !dbg !149
  store i32 0, ptr %3, align 4, !dbg !150
  br label %4, !dbg !152

4:                                                ; preds = %18, %0
  %5 = load i32, ptr %3, align 4, !dbg !153
  %6 = icmp slt i32 %5, 2, !dbg !155
  br i1 %6, label %7, label %21, !dbg !156

7:                                                ; preds = %4
  %8 = load i32, ptr %3, align 4, !dbg !157
  %9 = sext i32 %8 to i64, !dbg !160
  %10 = getelementptr inbounds [2 x i64], ptr %2, i64 0, i64 %9, !dbg !160
  %11 = load i32, ptr %3, align 4, !dbg !161
  %12 = sext i32 %11 to i64, !dbg !162
  %13 = inttoptr i64 %12 to ptr, !dbg !163
  %14 = call signext i32 @pthread_create(ptr noundef %10, ptr noundef null, ptr noundef @run, ptr noundef %13) #5, !dbg !164
  %15 = icmp ne i32 %14, 0, !dbg !165
  br i1 %15, label %16, label %17, !dbg !166

16:                                               ; preds = %7
  call void @exit(i32 noundef signext 1) #6, !dbg !167
  unreachable, !dbg !167

17:                                               ; preds = %7
  br label %18, !dbg !169

18:                                               ; preds = %17
  %19 = load i32, ptr %3, align 4, !dbg !170
  %20 = add nsw i32 %19, 1, !dbg !170
  store i32 %20, ptr %3, align 4, !dbg !170
  br label %4, !dbg !171, !llvm.loop !172

21:                                               ; preds = %4
  store i32 0, ptr %3, align 4, !dbg !174
  br label %22, !dbg !176

22:                                               ; preds = %34, %21
  %23 = load i32, ptr %3, align 4, !dbg !177
  %24 = icmp slt i32 %23, 2, !dbg !179
  br i1 %24, label %25, label %37, !dbg !180

25:                                               ; preds = %22
  %26 = load i32, ptr %3, align 4, !dbg !181
  %27 = sext i32 %26 to i64, !dbg !184
  %28 = getelementptr inbounds [2 x i64], ptr %2, i64 0, i64 %27, !dbg !184
  %29 = load i64, ptr %28, align 8, !dbg !184
  %30 = call signext i32 @pthread_join(i64 noundef %29, ptr noundef null), !dbg !185
  %31 = icmp ne i32 %30, 0, !dbg !186
  br i1 %31, label %32, label %33, !dbg !187

32:                                               ; preds = %25
  call void @exit(i32 noundef signext 1) #6, !dbg !188
  unreachable, !dbg !188

33:                                               ; preds = %25
  br label %34, !dbg !190

34:                                               ; preds = %33
  %35 = load i32, ptr %3, align 4, !dbg !191
  %36 = add nsw i32 %35, 1, !dbg !191
  store i32 %36, ptr %3, align 4, !dbg !191
  br label %22, !dbg !192, !llvm.loop !193

37:                                               ; preds = %22
  %38 = load i32, ptr @x, align 4, !dbg !195
  %39 = icmp eq i32 %38, 2, !dbg !195
  br i1 %39, label %40, label %44, !dbg !195

40:                                               ; preds = %37
  %41 = load i32, ptr @y, align 4, !dbg !195
  %42 = icmp eq i32 %41, 2, !dbg !195
  br i1 %42, label %43, label %44, !dbg !198

43:                                               ; preds = %40
  br label %45, !dbg !198

44:                                               ; preds = %40, %37
  call void @__assert_fail(ptr noundef @.str, ptr noundef @.str.1, i32 noundef zeroext 59, ptr noundef @__PRETTY_FUNCTION__.main) #7, !dbg !195
  unreachable, !dbg !195

45:                                               ; preds = %43
  ret i32 0, !dbg !199
}

; Function Attrs: noinline nounwind optnone uwtable
define internal void @ck_spinlock_dec_init(ptr noundef %0) #0 !dbg !200 {
  %2 = alloca ptr, align 8
  store ptr %0, ptr %2, align 8
    #dbg_declare(ptr %2, !201, !DIExpression(), !202)
  %3 = load ptr, ptr %2, align 8, !dbg !203
  %4 = getelementptr inbounds %struct.ck_spinlock_dec, ptr %3, i32 0, i32 0, !dbg !204
  store i32 1, ptr %4, align 4, !dbg !205
  call void @ck_pr_barrier(), !dbg !206
  ret void, !dbg !207
}

; Function Attrs: nounwind
declare signext i32 @pthread_create(ptr noundef, ptr noundef, ptr noundef, ptr noundef) #2

; Function Attrs: noreturn nounwind
declare void @exit(i32 noundef signext) #3

declare signext i32 @pthread_join(i64 noundef, ptr noundef) #1

; Function Attrs: cold noreturn nounwind
declare void @__assert_fail(ptr noundef, ptr noundef, i32 noundef zeroext, ptr noundef) #4

; Function Attrs: noinline nounwind optnone uwtable
define internal zeroext i32 @ck_pr_fas_uint(ptr noundef %0, i32 noundef zeroext %1) #0 !dbg !208 {
  %3 = alloca ptr, align 8
  %4 = alloca i32, align 4
  %5 = alloca i32, align 4
  store ptr %0, ptr %3, align 8
    #dbg_declare(ptr %3, !212, !DIExpression(), !213)
  store i32 %1, ptr %4, align 4
    #dbg_declare(ptr %4, !214, !DIExpression(), !213)
    #dbg_declare(ptr %5, !215, !DIExpression(), !213)
  %6 = load ptr, ptr %3, align 8, !dbg !213
  %7 = load i32, ptr %4, align 4, !dbg !213
  %8 = call i32 asm sideeffect "1:lwarx $0, 0, $1;stwcx. $2, 0, $1;bne- 1b;", "=&r,r,r,~{memory},~{cc}"(ptr %6, i32 %7) #5, !dbg !213, !srcloc !216
  store i32 %8, ptr %5, align 4, !dbg !213
  %9 = load i32, ptr %5, align 4, !dbg !213
  ret i32 %9, !dbg !213
}

; Function Attrs: noinline nounwind optnone uwtable
define internal void @ck_pr_fence_lock() #0 !dbg !217 {
  call void @ck_pr_fence_strict_lock(), !dbg !221
  ret void, !dbg !221
}

; Function Attrs: noinline nounwind optnone uwtable
define internal void @ck_pr_fence_strict_lock() #0 !dbg !222 {
  call void asm sideeffect "sync", "~{memory}"() #5, !dbg !223, !srcloc !224
  ret void, !dbg !223
}

; Function Attrs: noinline nounwind optnone uwtable
define internal void @ck_pr_dec_uint_zero(ptr noundef %0, ptr noundef %1) #0 !dbg !225 {
  %3 = alloca ptr, align 8
  %4 = alloca ptr, align 8
  store ptr %0, ptr %3, align 8
    #dbg_declare(ptr %3, !229, !DIExpression(), !230)
  store ptr %1, ptr %4, align 8
    #dbg_declare(ptr %4, !231, !DIExpression(), !230)
  %5 = load ptr, ptr %3, align 8, !dbg !230
  %6 = call zeroext i1 @ck_pr_dec_uint_is_zero(ptr noundef %5), !dbg !230
  %7 = load ptr, ptr %4, align 8, !dbg !230
  %8 = zext i1 %6 to i8, !dbg !230
  store i8 %8, ptr %7, align 1, !dbg !230
  ret void, !dbg !230
}

; Function Attrs: noinline nounwind optnone uwtable
define internal zeroext i32 @ck_pr_md_load_uint(ptr noundef %0) #0 !dbg !232 {
  %2 = alloca ptr, align 8
  %3 = alloca i32, align 4
  store ptr %0, ptr %2, align 8
    #dbg_declare(ptr %2, !235, !DIExpression(), !236)
    #dbg_declare(ptr %3, !237, !DIExpression(), !236)
  %4 = load ptr, ptr %2, align 8, !dbg !236
  %5 = call i32 asm sideeffect "lwz${1:U}${1:X} $0, $1", "=r,*m,~{memory}"(ptr elementtype(i32) %4) #5, !dbg !236, !srcloc !238
  store i32 %5, ptr %3, align 4, !dbg !236
  %6 = load i32, ptr %3, align 4, !dbg !236
  ret i32 %6, !dbg !236
}

; Function Attrs: noinline nounwind optnone uwtable
define internal void @ck_pr_stall() #0 !dbg !239 {
  call void asm sideeffect "or 1, 1, 1;or 2, 2, 2;", "~{memory}"() #5, !dbg !240, !srcloc !241
  ret void, !dbg !242
}

; Function Attrs: noinline nounwind optnone uwtable
define internal zeroext i1 @ck_pr_dec_uint_is_zero(ptr noundef %0) #0 !dbg !243 {
  %2 = alloca ptr, align 8
  %3 = alloca i32, align 4
  %4 = alloca i32, align 4
  store ptr %0, ptr %2, align 8
    #dbg_declare(ptr %2, !246, !DIExpression(), !247)
    #dbg_declare(ptr %3, !248, !DIExpression(), !247)
    #dbg_declare(ptr %4, !249, !DIExpression(), !247)
  %5 = load ptr, ptr %2, align 8, !dbg !247
  %6 = call zeroext i32 @ck_pr_md_load_uint(ptr noundef %5), !dbg !247
  store i32 %6, ptr %4, align 4, !dbg !247
  %7 = load i32, ptr %4, align 4, !dbg !247
  store i32 %7, ptr %3, align 4, !dbg !247
  br label %8, !dbg !247

8:                                                ; preds = %16, %1
  %9 = load ptr, ptr %2, align 8, !dbg !247
  %10 = load i32, ptr %3, align 4, !dbg !247
  %11 = load i32, ptr %3, align 4, !dbg !247
  %12 = sub i32 %11, 1, !dbg !247
  %13 = call zeroext i1 @ck_pr_cas_uint_value(ptr noundef %9, i32 noundef zeroext %10, i32 noundef zeroext %12, ptr noundef %3), !dbg !247
  %14 = zext i1 %13 to i32, !dbg !247
  %15 = icmp eq i32 %14, 0, !dbg !247
  br i1 %15, label %16, label %17, !dbg !247

16:                                               ; preds = %8
  call void @ck_pr_stall(), !dbg !247
  br label %8, !dbg !247, !llvm.loop !250

17:                                               ; preds = %8
  %18 = load i32, ptr %3, align 4, !dbg !247
  %19 = icmp eq i32 %18, 1, !dbg !247
  ret i1 %19, !dbg !247
}

; Function Attrs: noinline nounwind optnone uwtable
define internal zeroext i1 @ck_pr_cas_uint_value(ptr noundef %0, i32 noundef zeroext %1, i32 noundef zeroext %2, ptr noundef %3) #0 !dbg !251 {
  %5 = alloca ptr, align 8
  %6 = alloca i32, align 4
  %7 = alloca i32, align 4
  %8 = alloca ptr, align 8
  %9 = alloca i32, align 4
  store ptr %0, ptr %5, align 8
    #dbg_declare(ptr %5, !254, !DIExpression(), !255)
  store i32 %1, ptr %6, align 4
    #dbg_declare(ptr %6, !256, !DIExpression(), !255)
  store i32 %2, ptr %7, align 4
    #dbg_declare(ptr %7, !257, !DIExpression(), !255)
  store ptr %3, ptr %8, align 8
    #dbg_declare(ptr %8, !258, !DIExpression(), !255)
    #dbg_declare(ptr %9, !259, !DIExpression(), !255)
  %10 = load ptr, ptr %5, align 8, !dbg !255
  %11 = load i32, ptr %7, align 4, !dbg !255
  %12 = load i32, ptr %6, align 4, !dbg !255
  %13 = call i32 asm sideeffect "1:lwarx $0, 0, $1;cmpw  0, $0, $3;bne-  2f;stwcx. $2, 0, $1;bne-  1b;2:", "=&r,r,r,r,~{memory},~{cc}"(ptr %10, i32 %11, i32 %12) #5, !dbg !255, !srcloc !260
  store i32 %13, ptr %9, align 4, !dbg !255
  %14 = load i32, ptr %9, align 4, !dbg !255
  %15 = load ptr, ptr %8, align 8, !dbg !255
  store i32 %14, ptr %15, align 4, !dbg !255
  %16 = load i32, ptr %9, align 4, !dbg !255
  %17 = load i32, ptr %6, align 4, !dbg !255
  %18 = icmp eq i32 %16, %17, !dbg !255
  ret i1 %18, !dbg !255
}

; Function Attrs: noinline nounwind optnone uwtable
define internal void @ck_pr_fence_unlock() #0 !dbg !261 {
  call void @ck_pr_fence_strict_unlock(), !dbg !262
  ret void, !dbg !262
}

; Function Attrs: noinline nounwind optnone uwtable
define internal void @ck_pr_md_store_uint(ptr noundef %0, i32 noundef zeroext %1) #0 !dbg !263 {
  %3 = alloca ptr, align 8
  %4 = alloca i32, align 4
  store ptr %0, ptr %3, align 8
    #dbg_declare(ptr %3, !266, !DIExpression(), !267)
  store i32 %1, ptr %4, align 4
    #dbg_declare(ptr %4, !268, !DIExpression(), !267)
  %5 = load ptr, ptr %3, align 8, !dbg !267
  %6 = load i32, ptr %4, align 4, !dbg !267
  call void asm sideeffect "stw${0:U}${0:X} $1, $0", "=*m,r,~{memory}"(ptr elementtype(i32) %5, i32 %6) #5, !dbg !267, !srcloc !269
  ret void, !dbg !267
}

; Function Attrs: noinline nounwind optnone uwtable
define internal void @ck_pr_fence_strict_unlock() #0 !dbg !270 {
  call void asm sideeffect "sync", "~{memory}"() #5, !dbg !271, !srcloc !272
  ret void, !dbg !271
}

; Function Attrs: noinline nounwind optnone uwtable
define internal void @ck_pr_barrier() #0 !dbg !273 {
  call void asm sideeffect "", "~{memory}"() #5, !dbg !275, !srcloc !276
  ret void, !dbg !277
}

attributes #0 = { noinline nounwind optnone uwtable "frame-pointer"="all" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="ppc64le" "target-features"="+altivec,+bpermd,+crbits,+crypto,+direct-move,+extdiv,+htm,+isa-v206-instructions,+isa-v207-instructions,+power8-vector,+vsx,-aix-shared-lib-tls-model-opt,-aix-small-local-dynamic-tls,-aix-small-local-exec-tls,-isa-v30-instructions,-power9-vector,-privileged,-quadword-atomics,-rop-protect,-spe" }
attributes #1 = { "frame-pointer"="all" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="ppc64le" "target-features"="+altivec,+bpermd,+crbits,+crypto,+direct-move,+extdiv,+htm,+isa-v206-instructions,+isa-v207-instructions,+power8-vector,+vsx,-aix-shared-lib-tls-model-opt,-aix-small-local-dynamic-tls,-aix-small-local-exec-tls,-isa-v30-instructions,-power9-vector,-privileged,-quadword-atomics,-rop-protect,-spe" }
attributes #2 = { nounwind "frame-pointer"="all" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="ppc64le" "target-features"="+altivec,+bpermd,+crbits,+crypto,+direct-move,+extdiv,+htm,+isa-v206-instructions,+isa-v207-instructions,+power8-vector,+vsx,-aix-shared-lib-tls-model-opt,-aix-small-local-dynamic-tls,-aix-small-local-exec-tls,-isa-v30-instructions,-power9-vector,-privileged,-quadword-atomics,-rop-protect,-spe" }
attributes #3 = { noreturn nounwind "frame-pointer"="all" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="ppc64le" "target-features"="+altivec,+bpermd,+crbits,+crypto,+direct-move,+extdiv,+htm,+isa-v206-instructions,+isa-v207-instructions,+power8-vector,+vsx,-aix-shared-lib-tls-model-opt,-aix-small-local-dynamic-tls,-aix-small-local-exec-tls,-isa-v30-instructions,-power9-vector,-privileged,-quadword-atomics,-rop-protect,-spe" }
attributes #4 = { cold noreturn nounwind "frame-pointer"="all" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="ppc64le" "target-features"="+altivec,+bpermd,+crbits,+crypto,+direct-move,+extdiv,+htm,+isa-v206-instructions,+isa-v207-instructions,+power8-vector,+vsx,-aix-shared-lib-tls-model-opt,-aix-small-local-dynamic-tls,-aix-small-local-exec-tls,-isa-v30-instructions,-power9-vector,-privileged,-quadword-atomics,-rop-protect,-spe" }
attributes #5 = { nounwind }
attributes #6 = { noreturn nounwind }
attributes #7 = { cold noreturn nounwind }

!llvm.dbg.cu = !{!2}
!llvm.module.flags = !{!47, !48, !49, !50, !51, !52, !53}
!llvm.ident = !{!54}

!0 = !DIGlobalVariableExpression(var: !1, expr: !DIExpression())
!1 = distinct !DIGlobalVariable(name: "x", scope: !2, file: !3, line: 12, type: !19, isLocal: false, isDefinition: true)
!2 = distinct !DICompileUnit(language: DW_LANG_C11, file: !3, producer: "Debian clang version 19.1.7 (3+b1)", isOptimized: false, runtimeVersion: 0, emissionKind: FullDebug, retainedTypes: !4, globals: !16, splitDebugInlining: false, nameTableKind: None)
!3 = !DIFile(filename: "benchmarks/ck/declock.c", directory: "/opt/dat3m", checksumkind: CSK_MD5, checksum: "30fa24ff6bfc9964c8665f42f6017fd2")
!4 = !{!5, !8, !9, !12, !13, !14}
!5 = !DIDerivedType(tag: DW_TAG_typedef, name: "intptr_t", file: !6, line: 76, baseType: !7)
!6 = !DIFile(filename: "/usr/powerpc64le-linux-gnu/include/stdint.h", directory: "", checksumkind: CSK_MD5, checksum: "a010b332c1b55b6d664dc31f0502baaf")
!7 = !DIBasicType(name: "long", size: 64, encoding: DW_ATE_signed)
!8 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: null, size: 64)
!9 = !DIDerivedType(tag: DW_TAG_typedef, name: "size_t", file: !10, line: 18, baseType: !11)
!10 = !DIFile(filename: "/usr/lib/llvm-19/lib/clang/19/include/__stddef_size_t.h", directory: "", checksumkind: CSK_MD5, checksum: "2c44e821a2b1951cde2eb0fb2e656867")
!11 = !DIBasicType(name: "unsigned long", size: 64, encoding: DW_ATE_unsigned)
!12 = !DIBasicType(name: "unsigned int", size: 32, encoding: DW_ATE_unsigned)
!13 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !12, size: 64)
!14 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !15, size: 64)
!15 = !DIDerivedType(tag: DW_TAG_const_type, baseType: !12)
!16 = !{!0, !17, !20, !26, !31, !37, !44}
!17 = !DIGlobalVariableExpression(var: !18, expr: !DIExpression())
!18 = distinct !DIGlobalVariable(name: "y", scope: !2, file: !3, line: 12, type: !19, isLocal: false, isDefinition: true)
!19 = !DIBasicType(name: "int", size: 32, encoding: DW_ATE_signed)
!20 = !DIGlobalVariableExpression(var: !21, expr: !DIExpression())
!21 = distinct !DIGlobalVariable(scope: null, file: !3, line: 59, type: !22, isLocal: true, isDefinition: true)
!22 = !DICompositeType(tag: DW_TAG_array_type, baseType: !23, size: 248, elements: !24)
!23 = !DIBasicType(name: "char", size: 8, encoding: DW_ATE_unsigned_char)
!24 = !{!25}
!25 = !DISubrange(count: 31)
!26 = !DIGlobalVariableExpression(var: !27, expr: !DIExpression())
!27 = distinct !DIGlobalVariable(scope: null, file: !3, line: 59, type: !28, isLocal: true, isDefinition: true)
!28 = !DICompositeType(tag: DW_TAG_array_type, baseType: !23, size: 192, elements: !29)
!29 = !{!30}
!30 = !DISubrange(count: 24)
!31 = !DIGlobalVariableExpression(var: !32, expr: !DIExpression())
!32 = distinct !DIGlobalVariable(scope: null, file: !3, line: 59, type: !33, isLocal: true, isDefinition: true)
!33 = !DICompositeType(tag: DW_TAG_array_type, baseType: !34, size: 88, elements: !35)
!34 = !DIDerivedType(tag: DW_TAG_const_type, baseType: !23)
!35 = !{!36}
!36 = !DISubrange(count: 11)
!37 = !DIGlobalVariableExpression(var: !38, expr: !DIExpression())
!38 = distinct !DIGlobalVariable(name: "lock", scope: !2, file: !3, line: 13, type: !39, isLocal: false, isDefinition: true)
!39 = !DIDerivedType(tag: DW_TAG_typedef, name: "ck_spinlock_dec_t", file: !40, line: 46, baseType: !41)
!40 = !DIFile(filename: "ck/include/spinlock/dec.h", directory: "/opt", checksumkind: CSK_MD5, checksum: "ebf75fdec979dfc7f06fb0ef6eee88f9")
!41 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "ck_spinlock_dec", file: !40, line: 43, size: 32, elements: !42)
!42 = !{!43}
!43 = !DIDerivedType(tag: DW_TAG_member, name: "value", scope: !41, file: !40, line: 44, baseType: !12, size: 32)
!44 = !DIGlobalVariableExpression(var: !45, expr: !DIExpression())
!45 = distinct !DIGlobalVariable(name: "nodes", scope: !2, file: !3, line: 14, type: !46, isLocal: false, isDefinition: true)
!46 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !39, size: 64)
!47 = !{i32 7, !"Dwarf Version", i32 5}
!48 = !{i32 2, !"Debug Info Version", i32 3}
!49 = !{i32 1, !"wchar_size", i32 4}
!50 = !{i32 8, !"PIC Level", i32 2}
!51 = !{i32 7, !"PIE Level", i32 2}
!52 = !{i32 7, !"uwtable", i32 2}
!53 = !{i32 7, !"frame-pointer", i32 2}
!54 = !{!"Debian clang version 19.1.7 (3+b1)"}
!55 = distinct !DISubprogram(name: "run", scope: !3, file: !3, line: 16, type: !56, scopeLine: 17, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !2, retainedNodes: !58)
!56 = !DISubroutineType(types: !57)
!57 = !{!8, !8}
!58 = !{}
!59 = !DILocalVariable(name: "arg", arg: 1, scope: !55, file: !3, line: 16, type: !8)
!60 = !DILocation(line: 16, column: 17, scope: !55)
!61 = !DILocalVariable(name: "tid", scope: !55, file: !3, line: 18, type: !5)
!62 = !DILocation(line: 18, column: 14, scope: !55)
!63 = !DILocation(line: 18, column: 31, scope: !55)
!64 = !DILocation(line: 18, column: 21, scope: !55)
!65 = !DILocation(line: 20, column: 9, scope: !66)
!66 = distinct !DILexicalBlock(scope: !55, file: !3, line: 20, column: 9)
!67 = !DILocation(line: 20, column: 13, scope: !66)
!68 = !DILocation(line: 20, column: 9, scope: !55)
!69 = !DILocalVariable(name: "acquired", scope: !70, file: !3, line: 22, type: !71)
!70 = distinct !DILexicalBlock(scope: !66, file: !3, line: 21, column: 5)
!71 = !DIBasicType(name: "_Bool", size: 8, encoding: DW_ATE_boolean)
!72 = !DILocation(line: 22, column: 14, scope: !70)
!73 = !DILocation(line: 22, column: 25, scope: !70)
!74 = !DILocation(line: 23, column: 27, scope: !70)
!75 = !DILocation(line: 23, column: 9, scope: !70)
!76 = !DILocation(line: 24, column: 5, scope: !70)
!77 = !DILocation(line: 27, column: 9, scope: !78)
!78 = distinct !DILexicalBlock(scope: !66, file: !3, line: 26, column: 5)
!79 = !DILocation(line: 29, column: 6, scope: !55)
!80 = !DILocation(line: 30, column: 6, scope: !55)
!81 = !DILocation(line: 31, column: 5, scope: !55)
!82 = !DILocation(line: 33, column: 5, scope: !55)
!83 = distinct !DISubprogram(name: "ck_spinlock_dec_trylock", scope: !40, file: !40, line: 60, type: !84, scopeLine: 61, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2, retainedNodes: !58)
!84 = !DISubroutineType(types: !85)
!85 = !{!71, !86}
!86 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !41, size: 64)
!87 = !DILocalVariable(name: "lock", arg: 1, scope: !83, file: !40, line: 60, type: !86)
!88 = !DILocation(line: 60, column: 49, scope: !83)
!89 = !DILocalVariable(name: "value", scope: !83, file: !40, line: 62, type: !12)
!90 = !DILocation(line: 62, column: 15, scope: !83)
!91 = !DILocation(line: 64, column: 26, scope: !83)
!92 = !DILocation(line: 64, column: 32, scope: !83)
!93 = !DILocation(line: 64, column: 10, scope: !83)
!94 = !DILocation(line: 64, column: 8, scope: !83)
!95 = !DILocation(line: 65, column: 2, scope: !83)
!96 = !DILocation(line: 66, column: 9, scope: !83)
!97 = !DILocation(line: 66, column: 15, scope: !83)
!98 = !DILocation(line: 66, column: 2, scope: !83)
!99 = distinct !DISubprogram(name: "ck_spinlock_dec_lock", scope: !40, file: !40, line: 80, type: !100, scopeLine: 81, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2, retainedNodes: !58)
!100 = !DISubroutineType(types: !101)
!101 = !{null, !86}
!102 = !DILocalVariable(name: "lock", arg: 1, scope: !99, file: !40, line: 80, type: !86)
!103 = !DILocation(line: 80, column: 46, scope: !99)
!104 = !DILocalVariable(name: "r", scope: !99, file: !40, line: 82, type: !71)
!105 = !DILocation(line: 82, column: 7, scope: !99)
!106 = !DILocation(line: 84, column: 2, scope: !99)
!107 = !DILocation(line: 90, column: 24, scope: !108)
!108 = distinct !DILexicalBlock(scope: !109, file: !40, line: 84, column: 11)
!109 = distinct !DILexicalBlock(scope: !110, file: !40, line: 84, column: 2)
!110 = distinct !DILexicalBlock(scope: !99, file: !40, line: 84, column: 2)
!111 = !DILocation(line: 90, column: 30, scope: !108)
!112 = !DILocation(line: 90, column: 3, scope: !108)
!113 = !DILocation(line: 91, column: 7, scope: !114)
!114 = distinct !DILexicalBlock(scope: !108, file: !40, line: 91, column: 7)
!115 = !DILocation(line: 91, column: 9, scope: !114)
!116 = !DILocation(line: 91, column: 7, scope: !108)
!117 = !DILocation(line: 92, column: 4, scope: !114)
!118 = !DILocation(line: 95, column: 3, scope: !108)
!119 = !DILocation(line: 95, column: 10, scope: !108)
!120 = !DILocation(line: 95, column: 40, scope: !108)
!121 = !DILocation(line: 96, column: 4, scope: !108)
!122 = distinct !{!122, !118, !123, !124}
!123 = !DILocation(line: 96, column: 16, scope: !108)
!124 = !{!"llvm.loop.mustprogress"}
!125 = !DILocation(line: 84, column: 2, scope: !109)
!126 = distinct !{!126, !127, !128}
!127 = !DILocation(line: 84, column: 2, scope: !110)
!128 = !DILocation(line: 97, column: 2, scope: !110)
!129 = !DILocation(line: 99, column: 2, scope: !99)
!130 = !DILocation(line: 100, column: 2, scope: !99)
!131 = distinct !DISubprogram(name: "ck_spinlock_dec_unlock", scope: !40, file: !40, line: 123, type: !100, scopeLine: 124, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2, retainedNodes: !58)
!132 = !DILocalVariable(name: "lock", arg: 1, scope: !131, file: !40, line: 123, type: !86)
!133 = !DILocation(line: 123, column: 48, scope: !131)
!134 = !DILocation(line: 126, column: 2, scope: !131)
!135 = !DILocation(line: 132, column: 2, scope: !131)
!136 = !DILocation(line: 133, column: 2, scope: !131)
!137 = distinct !DISubprogram(name: "main", scope: !3, file: !3, line: 36, type: !138, scopeLine: 37, spFlags: DISPFlagDefinition, unit: !2, retainedNodes: !58)
!138 = !DISubroutineType(types: !139)
!139 = !{!19}
!140 = !DILocalVariable(name: "threads", scope: !137, file: !3, line: 38, type: !141)
!141 = !DICompositeType(tag: DW_TAG_array_type, baseType: !142, size: 128, elements: !144)
!142 = !DIDerivedType(tag: DW_TAG_typedef, name: "pthread_t", file: !143, line: 27, baseType: !11)
!143 = !DIFile(filename: "/usr/powerpc64le-linux-gnu/include/bits/pthreadtypes.h", directory: "", checksumkind: CSK_MD5, checksum: "8e06fe5d0f3f3d4ee6a7a8929dd2b809")
!144 = !{!145}
!145 = !DISubrange(count: 2)
!146 = !DILocation(line: 38, column: 15, scope: !137)
!147 = !DILocalVariable(name: "i", scope: !137, file: !3, line: 39, type: !19)
!148 = !DILocation(line: 39, column: 9, scope: !137)
!149 = !DILocation(line: 41, column: 5, scope: !137)
!150 = !DILocation(line: 43, column: 12, scope: !151)
!151 = distinct !DILexicalBlock(scope: !137, file: !3, line: 43, column: 5)
!152 = !DILocation(line: 43, column: 10, scope: !151)
!153 = !DILocation(line: 43, column: 17, scope: !154)
!154 = distinct !DILexicalBlock(scope: !151, file: !3, line: 43, column: 5)
!155 = !DILocation(line: 43, column: 19, scope: !154)
!156 = !DILocation(line: 43, column: 5, scope: !151)
!157 = !DILocation(line: 45, column: 37, scope: !158)
!158 = distinct !DILexicalBlock(scope: !159, file: !3, line: 45, column: 13)
!159 = distinct !DILexicalBlock(scope: !154, file: !3, line: 44, column: 5)
!160 = !DILocation(line: 45, column: 29, scope: !158)
!161 = !DILocation(line: 45, column: 68, scope: !158)
!162 = !DILocation(line: 45, column: 60, scope: !158)
!163 = !DILocation(line: 45, column: 52, scope: !158)
!164 = !DILocation(line: 45, column: 13, scope: !158)
!165 = !DILocation(line: 45, column: 71, scope: !158)
!166 = !DILocation(line: 45, column: 13, scope: !159)
!167 = !DILocation(line: 47, column: 13, scope: !168)
!168 = distinct !DILexicalBlock(scope: !158, file: !3, line: 46, column: 9)
!169 = !DILocation(line: 49, column: 5, scope: !159)
!170 = !DILocation(line: 43, column: 32, scope: !154)
!171 = !DILocation(line: 43, column: 5, scope: !154)
!172 = distinct !{!172, !156, !173, !124}
!173 = !DILocation(line: 49, column: 5, scope: !151)
!174 = !DILocation(line: 51, column: 12, scope: !175)
!175 = distinct !DILexicalBlock(scope: !137, file: !3, line: 51, column: 5)
!176 = !DILocation(line: 51, column: 10, scope: !175)
!177 = !DILocation(line: 51, column: 17, scope: !178)
!178 = distinct !DILexicalBlock(scope: !175, file: !3, line: 51, column: 5)
!179 = !DILocation(line: 51, column: 19, scope: !178)
!180 = !DILocation(line: 51, column: 5, scope: !175)
!181 = !DILocation(line: 53, column: 34, scope: !182)
!182 = distinct !DILexicalBlock(scope: !183, file: !3, line: 53, column: 13)
!183 = distinct !DILexicalBlock(scope: !178, file: !3, line: 52, column: 5)
!184 = !DILocation(line: 53, column: 26, scope: !182)
!185 = !DILocation(line: 53, column: 13, scope: !182)
!186 = !DILocation(line: 53, column: 44, scope: !182)
!187 = !DILocation(line: 53, column: 13, scope: !183)
!188 = !DILocation(line: 55, column: 13, scope: !189)
!189 = distinct !DILexicalBlock(scope: !182, file: !3, line: 54, column: 9)
!190 = !DILocation(line: 57, column: 5, scope: !183)
!191 = !DILocation(line: 51, column: 32, scope: !178)
!192 = !DILocation(line: 51, column: 5, scope: !178)
!193 = distinct !{!193, !180, !194, !124}
!194 = !DILocation(line: 57, column: 5, scope: !175)
!195 = !DILocation(line: 59, column: 5, scope: !196)
!196 = distinct !DILexicalBlock(scope: !197, file: !3, line: 59, column: 5)
!197 = distinct !DILexicalBlock(scope: !137, file: !3, line: 59, column: 5)
!198 = !DILocation(line: 59, column: 5, scope: !197)
!199 = !DILocation(line: 61, column: 5, scope: !137)
!200 = distinct !DISubprogram(name: "ck_spinlock_dec_init", scope: !40, file: !40, line: 51, type: !100, scopeLine: 52, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2, retainedNodes: !58)
!201 = !DILocalVariable(name: "lock", arg: 1, scope: !200, file: !40, line: 51, type: !86)
!202 = !DILocation(line: 51, column: 46, scope: !200)
!203 = !DILocation(line: 54, column: 2, scope: !200)
!204 = !DILocation(line: 54, column: 8, scope: !200)
!205 = !DILocation(line: 54, column: 14, scope: !200)
!206 = !DILocation(line: 55, column: 2, scope: !200)
!207 = !DILocation(line: 56, column: 2, scope: !200)
!208 = distinct !DISubprogram(name: "ck_pr_fas_uint", scope: !209, file: !209, line: 216, type: !210, scopeLine: 216, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2, retainedNodes: !58)
!209 = !DIFile(filename: "ck/include/gcc/ppc/ck_pr.h", directory: "/opt", checksumkind: CSK_MD5, checksum: "fa9350cbb5c8cc386a29ef93d7cb3fc7")
!210 = !DISubroutineType(types: !211)
!211 = !{!12, !13, !12}
!212 = !DILocalVariable(name: "target", arg: 1, scope: !208, file: !209, line: 216, type: !13)
!213 = !DILocation(line: 216, column: 1, scope: !208)
!214 = !DILocalVariable(name: "v", arg: 2, scope: !208, file: !209, line: 216, type: !12)
!215 = !DILocalVariable(name: "previous", scope: !208, file: !209, line: 216, type: !12)
!216 = !{i64 2147733822}
!217 = distinct !DISubprogram(name: "ck_pr_fence_lock", scope: !218, file: !218, line: 122, type: !219, scopeLine: 122, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2)
!218 = !DIFile(filename: "ck/include/ck_pr.h", directory: "/opt", checksumkind: CSK_MD5, checksum: "a04525ce1c6aca0c6489b709b33f6356")
!219 = !DISubroutineType(types: !220)
!220 = !{null}
!221 = !DILocation(line: 122, column: 1, scope: !217)
!222 = distinct !DISubprogram(name: "ck_pr_fence_strict_lock", scope: !209, file: !209, line: 89, type: !219, scopeLine: 89, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2)
!223 = !DILocation(line: 89, column: 1, scope: !222)
!224 = !{i64 2147721136}
!225 = distinct !DISubprogram(name: "ck_pr_dec_uint_zero", scope: !218, file: !218, line: 753, type: !226, scopeLine: 753, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2, retainedNodes: !58)
!226 = !DISubroutineType(types: !227)
!227 = !{null, !13, !228}
!228 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !71, size: 64)
!229 = !DILocalVariable(name: "target", arg: 1, scope: !225, file: !218, line: 753, type: !13)
!230 = !DILocation(line: 753, column: 1, scope: !225)
!231 = !DILocalVariable(name: "zero", arg: 2, scope: !225, file: !218, line: 753, type: !228)
!232 = distinct !DISubprogram(name: "ck_pr_md_load_uint", scope: !209, file: !209, line: 115, type: !233, scopeLine: 115, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2, retainedNodes: !58)
!233 = !DISubroutineType(types: !234)
!234 = !{!12, !14}
!235 = !DILocalVariable(name: "target", arg: 1, scope: !232, file: !209, line: 115, type: !14)
!236 = !DILocation(line: 115, column: 1, scope: !232)
!237 = !DILocalVariable(name: "r", scope: !232, file: !209, line: 115, type: !12)
!238 = !{i64 2147723309}
!239 = distinct !DISubprogram(name: "ck_pr_stall", scope: !209, file: !209, line: 55, type: !219, scopeLine: 56, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2)
!240 = !DILocation(line: 58, column: 2, scope: !239)
!241 = !{i64 225537}
!242 = !DILocation(line: 60, column: 2, scope: !239)
!243 = distinct !DISubprogram(name: "ck_pr_dec_uint_is_zero", scope: !218, file: !218, line: 753, type: !244, scopeLine: 753, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2, retainedNodes: !58)
!244 = !DISubroutineType(types: !245)
!245 = !{!71, !13}
!246 = !DILocalVariable(name: "target", arg: 1, scope: !243, file: !218, line: 753, type: !13)
!247 = !DILocation(line: 753, column: 1, scope: !243)
!248 = !DILocalVariable(name: "previous", scope: !243, file: !218, line: 753, type: !12)
!249 = !DILocalVariable(name: "punt", scope: !243, file: !218, line: 753, type: !12)
!250 = distinct !{!250, !247, !247, !124}
!251 = distinct !DISubprogram(name: "ck_pr_cas_uint_value", scope: !209, file: !209, line: 191, type: !252, scopeLine: 191, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2, retainedNodes: !58)
!252 = !DISubroutineType(types: !253)
!253 = !{!71, !13, !12, !12, !13}
!254 = !DILocalVariable(name: "target", arg: 1, scope: !251, file: !209, line: 191, type: !13)
!255 = !DILocation(line: 191, column: 1, scope: !251)
!256 = !DILocalVariable(name: "compare", arg: 2, scope: !251, file: !209, line: 191, type: !12)
!257 = !DILocalVariable(name: "set", arg: 3, scope: !251, file: !209, line: 191, type: !12)
!258 = !DILocalVariable(name: "value", arg: 4, scope: !251, file: !209, line: 191, type: !13)
!259 = !DILocalVariable(name: "previous", scope: !251, file: !209, line: 191, type: !12)
!260 = !{i64 2147730055}
!261 = distinct !DISubprogram(name: "ck_pr_fence_unlock", scope: !218, file: !218, line: 123, type: !219, scopeLine: 123, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2)
!262 = !DILocation(line: 123, column: 1, scope: !261)
!263 = distinct !DISubprogram(name: "ck_pr_md_store_uint", scope: !209, file: !209, line: 141, type: !264, scopeLine: 141, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2, retainedNodes: !58)
!264 = !DISubroutineType(types: !265)
!265 = !{null, !13, !12}
!266 = !DILocalVariable(name: "target", arg: 1, scope: !263, file: !209, line: 141, type: !13)
!267 = !DILocation(line: 141, column: 1, scope: !263)
!268 = !DILocalVariable(name: "v", arg: 2, scope: !263, file: !209, line: 141, type: !12)
!269 = !{i64 2147726249}
!270 = distinct !DISubprogram(name: "ck_pr_fence_strict_unlock", scope: !209, file: !209, line: 90, type: !219, scopeLine: 90, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2)
!271 = !DILocation(line: 90, column: 1, scope: !270)
!272 = !{i64 2147721338}
!273 = distinct !DISubprogram(name: "ck_pr_barrier", scope: !274, file: !274, line: 37, type: !219, scopeLine: 38, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2)
!274 = !DIFile(filename: "ck/include/gcc/ck_pr.h", directory: "/opt", checksumkind: CSK_MD5, checksum: "6bd985a96b46842a406b2123a32bcf68")
!275 = !DILocation(line: 40, column: 2, scope: !273)
!276 = !{i64 271996}
!277 = !DILocation(line: 41, column: 2, scope: !273)
