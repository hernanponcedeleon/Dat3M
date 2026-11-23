; ModuleID = 'benchmarks/ck/ticketlock.c'
source_filename = "benchmarks/ck/ticketlock.c"
target datalayout = "e-m:e-Fn32-i64:64-n32:64-S128-v256:256:256-v512:512:512"
target triple = "powerpc64le-unknown-linux-gnu"

%struct.ck_spinlock_ticket = type { i32, i32 }

@x = dso_local global i32 0, align 4, !dbg !0
@y = dso_local global i32 0, align 4, !dbg !18
@ticket_lock = dso_local global ptr null, align 8, !dbg !38
@.str = private unnamed_addr constant [31 x i8] c"x == NTHREADS && y == NTHREADS\00", align 1, !dbg !21
@.str.1 = private unnamed_addr constant [27 x i8] c"benchmarks/ck/ticketlock.c\00", align 1, !dbg !27
@__PRETTY_FUNCTION__.main = private unnamed_addr constant [11 x i8] c"int main()\00", align 1, !dbg !32

; Function Attrs: noinline nounwind optnone uwtable
define dso_local ptr @run(ptr noundef %0) #0 !dbg !48 {
  %2 = alloca ptr, align 8
  store ptr %0, ptr %2, align 8
    #dbg_declare(ptr %2, !52, !DIExpression(), !53)
  %3 = load ptr, ptr @ticket_lock, align 8, !dbg !54
  call void @ck_spinlock_ticket_lock(ptr noundef %3), !dbg !55
  %4 = load i32, ptr @x, align 4, !dbg !56
  %5 = add nsw i32 %4, 1, !dbg !56
  store i32 %5, ptr @x, align 4, !dbg !56
  %6 = load i32, ptr @y, align 4, !dbg !57
  %7 = add nsw i32 %6, 1, !dbg !57
  store i32 %7, ptr @y, align 4, !dbg !57
  %8 = load ptr, ptr @ticket_lock, align 8, !dbg !58
  call void @ck_spinlock_ticket_unlock(ptr noundef %8), !dbg !59
  ret ptr null, !dbg !60
}

; Function Attrs: noinline nounwind optnone uwtable
define internal void @ck_spinlock_ticket_lock(ptr noundef %0) #0 !dbg !61 {
  %2 = alloca ptr, align 8
  %3 = alloca i32, align 4
  store ptr %0, ptr %2, align 8
    #dbg_declare(ptr %2, !65, !DIExpression(), !66)
    #dbg_declare(ptr %3, !67, !DIExpression(), !68)
  %4 = load ptr, ptr %2, align 8, !dbg !69
  %5 = getelementptr inbounds %struct.ck_spinlock_ticket, ptr %4, i32 0, i32 0, !dbg !70
  %6 = call zeroext i32 @ck_pr_faa_uint(ptr noundef %5, i32 noundef zeroext 1), !dbg !71
  store i32 %6, ptr %3, align 4, !dbg !72
  br label %7, !dbg !73

7:                                                ; preds = %13, %1
  %8 = load ptr, ptr %2, align 8, !dbg !74
  %9 = getelementptr inbounds %struct.ck_spinlock_ticket, ptr %8, i32 0, i32 1, !dbg !74
  %10 = call zeroext i32 @ck_pr_md_load_uint(ptr noundef %9), !dbg !74
  %11 = load i32, ptr %3, align 4, !dbg !75
  %12 = icmp ne i32 %10, %11, !dbg !76
  br i1 %12, label %13, label %14, !dbg !73

13:                                               ; preds = %7
  call void @ck_pr_stall(), !dbg !77
  br label %7, !dbg !73, !llvm.loop !78

14:                                               ; preds = %7
  call void @ck_pr_fence_lock(), !dbg !81
  ret void, !dbg !82
}

; Function Attrs: noinline nounwind optnone uwtable
define internal void @ck_spinlock_ticket_unlock(ptr noundef %0) #0 !dbg !83 {
  %2 = alloca ptr, align 8
  %3 = alloca i32, align 4
  store ptr %0, ptr %2, align 8
    #dbg_declare(ptr %2, !84, !DIExpression(), !85)
    #dbg_declare(ptr %3, !86, !DIExpression(), !87)
  call void @ck_pr_fence_unlock(), !dbg !88
  %4 = load ptr, ptr %2, align 8, !dbg !89
  %5 = getelementptr inbounds %struct.ck_spinlock_ticket, ptr %4, i32 0, i32 1, !dbg !89
  %6 = call zeroext i32 @ck_pr_md_load_uint(ptr noundef %5), !dbg !89
  store i32 %6, ptr %3, align 4, !dbg !90
  %7 = load ptr, ptr %2, align 8, !dbg !91
  %8 = getelementptr inbounds %struct.ck_spinlock_ticket, ptr %7, i32 0, i32 1, !dbg !91
  %9 = load i32, ptr %3, align 4, !dbg !91
  %10 = add i32 %9, 1, !dbg !91
  call void @ck_pr_md_store_uint(ptr noundef %8, i32 noundef zeroext %10), !dbg !91
  ret void, !dbg !92
}

; Function Attrs: noinline nounwind optnone uwtable
define dso_local signext i32 @main() #0 !dbg !93 {
  %1 = alloca i32, align 4
  %2 = alloca [3 x i64], align 8
  %3 = alloca i32, align 4
  store i32 0, ptr %1, align 4
    #dbg_declare(ptr %2, !96, !DIExpression(), !103)
    #dbg_declare(ptr %3, !104, !DIExpression(), !105)
  %4 = call noalias ptr @malloc(i64 noundef 8) #6, !dbg !106
  store ptr %4, ptr @ticket_lock, align 8, !dbg !107
  %5 = load ptr, ptr @ticket_lock, align 8, !dbg !108
  call void @ck_spinlock_ticket_init(ptr noundef %5), !dbg !109
  store i32 0, ptr %3, align 4, !dbg !110
  br label %6, !dbg !112

6:                                                ; preds = %17, %0
  %7 = load i32, ptr %3, align 4, !dbg !113
  %8 = icmp slt i32 %7, 3, !dbg !115
  br i1 %8, label %9, label %20, !dbg !116

9:                                                ; preds = %6
  %10 = load i32, ptr %3, align 4, !dbg !117
  %11 = sext i32 %10 to i64, !dbg !120
  %12 = getelementptr inbounds [3 x i64], ptr %2, i64 0, i64 %11, !dbg !120
  %13 = call signext i32 @pthread_create(ptr noundef %12, ptr noundef null, ptr noundef @run, ptr noundef null) #7, !dbg !121
  %14 = icmp ne i32 %13, 0, !dbg !122
  br i1 %14, label %15, label %16, !dbg !123

15:                                               ; preds = %9
  call void @exit(i32 noundef signext 1) #8, !dbg !124
  unreachable, !dbg !124

16:                                               ; preds = %9
  br label %17, !dbg !126

17:                                               ; preds = %16
  %18 = load i32, ptr %3, align 4, !dbg !127
  %19 = add nsw i32 %18, 1, !dbg !127
  store i32 %19, ptr %3, align 4, !dbg !127
  br label %6, !dbg !128, !llvm.loop !129

20:                                               ; preds = %6
  store i32 0, ptr %3, align 4, !dbg !131
  br label %21, !dbg !133

21:                                               ; preds = %33, %20
  %22 = load i32, ptr %3, align 4, !dbg !134
  %23 = icmp slt i32 %22, 3, !dbg !136
  br i1 %23, label %24, label %36, !dbg !137

24:                                               ; preds = %21
  %25 = load i32, ptr %3, align 4, !dbg !138
  %26 = sext i32 %25 to i64, !dbg !141
  %27 = getelementptr inbounds [3 x i64], ptr %2, i64 0, i64 %26, !dbg !141
  %28 = load i64, ptr %27, align 8, !dbg !141
  %29 = call signext i32 @pthread_join(i64 noundef %28, ptr noundef null), !dbg !142
  %30 = icmp ne i32 %29, 0, !dbg !143
  br i1 %30, label %31, label %32, !dbg !144

31:                                               ; preds = %24
  call void @exit(i32 noundef signext 1) #8, !dbg !145
  unreachable, !dbg !145

32:                                               ; preds = %24
  br label %33, !dbg !147

33:                                               ; preds = %32
  %34 = load i32, ptr %3, align 4, !dbg !148
  %35 = add nsw i32 %34, 1, !dbg !148
  store i32 %35, ptr %3, align 4, !dbg !148
  br label %21, !dbg !149, !llvm.loop !150

36:                                               ; preds = %21
  %37 = load i32, ptr @x, align 4, !dbg !152
  %38 = icmp eq i32 %37, 3, !dbg !152
  br i1 %38, label %39, label %43, !dbg !152

39:                                               ; preds = %36
  %40 = load i32, ptr @y, align 4, !dbg !152
  %41 = icmp eq i32 %40, 3, !dbg !152
  br i1 %41, label %42, label %43, !dbg !155

42:                                               ; preds = %39
  br label %44, !dbg !155

43:                                               ; preds = %39, %36
  call void @__assert_fail(ptr noundef @.str, ptr noundef @.str.1, i32 noundef zeroext 50, ptr noundef @__PRETTY_FUNCTION__.main) #9, !dbg !152
  unreachable, !dbg !152

44:                                               ; preds = %42
  %45 = load ptr, ptr @ticket_lock, align 8, !dbg !156
  call void @free(ptr noundef %45) #7, !dbg !157
  ret i32 0, !dbg !158
}

; Function Attrs: nounwind allocsize(0)
declare noalias ptr @malloc(i64 noundef) #1

; Function Attrs: noinline nounwind optnone uwtable
define internal void @ck_spinlock_ticket_init(ptr noundef %0) #0 !dbg !159 {
  %2 = alloca ptr, align 8
  store ptr %0, ptr %2, align 8
    #dbg_declare(ptr %2, !160, !DIExpression(), !161)
  %3 = load ptr, ptr %2, align 8, !dbg !162
  %4 = getelementptr inbounds %struct.ck_spinlock_ticket, ptr %3, i32 0, i32 0, !dbg !163
  store i32 0, ptr %4, align 4, !dbg !164
  %5 = load ptr, ptr %2, align 8, !dbg !165
  %6 = getelementptr inbounds %struct.ck_spinlock_ticket, ptr %5, i32 0, i32 1, !dbg !166
  store i32 0, ptr %6, align 4, !dbg !167
  call void @ck_pr_barrier(), !dbg !168
  ret void, !dbg !169
}

; Function Attrs: nounwind
declare signext i32 @pthread_create(ptr noundef, ptr noundef, ptr noundef, ptr noundef) #2

; Function Attrs: noreturn nounwind
declare void @exit(i32 noundef signext) #3

declare signext i32 @pthread_join(i64 noundef, ptr noundef) #4

; Function Attrs: cold noreturn nounwind
declare void @__assert_fail(ptr noundef, ptr noundef, i32 noundef zeroext, ptr noundef) #5

; Function Attrs: nounwind
declare void @free(ptr noundef) #2

; Function Attrs: noinline nounwind optnone uwtable
define internal zeroext i32 @ck_pr_faa_uint(ptr noundef %0, i32 noundef zeroext %1) #0 !dbg !170 {
  %3 = alloca ptr, align 8
  %4 = alloca i32, align 4
  %5 = alloca i32, align 4
  %6 = alloca i32, align 4
  store ptr %0, ptr %3, align 8
    #dbg_declare(ptr %3, !174, !DIExpression(), !175)
  store i32 %1, ptr %4, align 4
    #dbg_declare(ptr %4, !176, !DIExpression(), !175)
    #dbg_declare(ptr %5, !177, !DIExpression(), !175)
    #dbg_declare(ptr %6, !178, !DIExpression(), !175)
  %7 = load ptr, ptr %3, align 8, !dbg !175
  %8 = load i32, ptr %4, align 4, !dbg !175
  %9 = call { i32, i32 } asm sideeffect "1:lwarx $0, 0, $2;add $1, $3, $0;stwcx. $1, 0, $2;bne-  1b;", "=&r,=&r,r,r,~{memory},~{cc}"(ptr %7, i32 %8) #7, !dbg !175, !srcloc !179
  %10 = extractvalue { i32, i32 } %9, 0, !dbg !175
  %11 = extractvalue { i32, i32 } %9, 1, !dbg !175
  store i32 %10, ptr %5, align 4, !dbg !175
  store i32 %11, ptr %6, align 4, !dbg !175
  %12 = load i32, ptr %5, align 4, !dbg !175
  ret i32 %12, !dbg !175
}

; Function Attrs: noinline nounwind optnone uwtable
define internal zeroext i32 @ck_pr_md_load_uint(ptr noundef %0) #0 !dbg !180 {
  %2 = alloca ptr, align 8
  %3 = alloca i32, align 4
  store ptr %0, ptr %2, align 8
    #dbg_declare(ptr %2, !183, !DIExpression(), !184)
    #dbg_declare(ptr %3, !185, !DIExpression(), !184)
  %4 = load ptr, ptr %2, align 8, !dbg !184
  %5 = call i32 asm sideeffect "lwz${1:U}${1:X} $0, $1", "=r,*m,~{memory}"(ptr elementtype(i32) %4) #7, !dbg !184, !srcloc !186
  store i32 %5, ptr %3, align 4, !dbg !184
  %6 = load i32, ptr %3, align 4, !dbg !184
  ret i32 %6, !dbg !184
}

; Function Attrs: noinline nounwind optnone uwtable
define internal void @ck_pr_stall() #0 !dbg !187 {
  call void asm sideeffect "or 1, 1, 1;or 2, 2, 2;", "~{memory}"() #7, !dbg !190, !srcloc !191
  ret void, !dbg !192
}

; Function Attrs: noinline nounwind optnone uwtable
define internal void @ck_pr_fence_lock() #0 !dbg !193 {
  call void @ck_pr_fence_strict_lock(), !dbg !195
  ret void, !dbg !195
}

; Function Attrs: noinline nounwind optnone uwtable
define internal void @ck_pr_fence_strict_lock() #0 !dbg !196 {
  call void asm sideeffect "sync", "~{memory}"() #7, !dbg !197, !srcloc !198
  ret void, !dbg !197
}

; Function Attrs: noinline nounwind optnone uwtable
define internal void @ck_pr_fence_unlock() #0 !dbg !199 {
  call void @ck_pr_fence_strict_unlock(), !dbg !200
  ret void, !dbg !200
}

; Function Attrs: noinline nounwind optnone uwtable
define internal void @ck_pr_md_store_uint(ptr noundef %0, i32 noundef zeroext %1) #0 !dbg !201 {
  %3 = alloca ptr, align 8
  %4 = alloca i32, align 4
  store ptr %0, ptr %3, align 8
    #dbg_declare(ptr %3, !204, !DIExpression(), !205)
  store i32 %1, ptr %4, align 4
    #dbg_declare(ptr %4, !206, !DIExpression(), !205)
  %5 = load ptr, ptr %3, align 8, !dbg !205
  %6 = load i32, ptr %4, align 4, !dbg !205
  call void asm sideeffect "stw${0:U}${0:X} $1, $0", "=*m,r,~{memory}"(ptr elementtype(i32) %5, i32 %6) #7, !dbg !205, !srcloc !207
  ret void, !dbg !205
}

; Function Attrs: noinline nounwind optnone uwtable
define internal void @ck_pr_fence_strict_unlock() #0 !dbg !208 {
  call void asm sideeffect "sync", "~{memory}"() #7, !dbg !209, !srcloc !210
  ret void, !dbg !209
}

; Function Attrs: noinline nounwind optnone uwtable
define internal void @ck_pr_barrier() #0 !dbg !211 {
  call void asm sideeffect "", "~{memory}"() #7, !dbg !213, !srcloc !214
  ret void, !dbg !215
}

attributes #0 = { noinline nounwind optnone uwtable "frame-pointer"="all" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="ppc64le" "target-features"="+altivec,+bpermd,+crbits,+crypto,+direct-move,+extdiv,+htm,+isa-v206-instructions,+isa-v207-instructions,+power8-vector,+vsx,-aix-shared-lib-tls-model-opt,-aix-small-local-dynamic-tls,-aix-small-local-exec-tls,-isa-v30-instructions,-power9-vector,-privileged,-quadword-atomics,-rop-protect,-spe" }
attributes #1 = { nounwind allocsize(0) "frame-pointer"="all" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="ppc64le" "target-features"="+altivec,+bpermd,+crbits,+crypto,+direct-move,+extdiv,+htm,+isa-v206-instructions,+isa-v207-instructions,+power8-vector,+vsx,-aix-shared-lib-tls-model-opt,-aix-small-local-dynamic-tls,-aix-small-local-exec-tls,-isa-v30-instructions,-power9-vector,-privileged,-quadword-atomics,-rop-protect,-spe" }
attributes #2 = { nounwind "frame-pointer"="all" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="ppc64le" "target-features"="+altivec,+bpermd,+crbits,+crypto,+direct-move,+extdiv,+htm,+isa-v206-instructions,+isa-v207-instructions,+power8-vector,+vsx,-aix-shared-lib-tls-model-opt,-aix-small-local-dynamic-tls,-aix-small-local-exec-tls,-isa-v30-instructions,-power9-vector,-privileged,-quadword-atomics,-rop-protect,-spe" }
attributes #3 = { noreturn nounwind "frame-pointer"="all" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="ppc64le" "target-features"="+altivec,+bpermd,+crbits,+crypto,+direct-move,+extdiv,+htm,+isa-v206-instructions,+isa-v207-instructions,+power8-vector,+vsx,-aix-shared-lib-tls-model-opt,-aix-small-local-dynamic-tls,-aix-small-local-exec-tls,-isa-v30-instructions,-power9-vector,-privileged,-quadword-atomics,-rop-protect,-spe" }
attributes #4 = { "frame-pointer"="all" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="ppc64le" "target-features"="+altivec,+bpermd,+crbits,+crypto,+direct-move,+extdiv,+htm,+isa-v206-instructions,+isa-v207-instructions,+power8-vector,+vsx,-aix-shared-lib-tls-model-opt,-aix-small-local-dynamic-tls,-aix-small-local-exec-tls,-isa-v30-instructions,-power9-vector,-privileged,-quadword-atomics,-rop-protect,-spe" }
attributes #5 = { cold noreturn nounwind "frame-pointer"="all" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="ppc64le" "target-features"="+altivec,+bpermd,+crbits,+crypto,+direct-move,+extdiv,+htm,+isa-v206-instructions,+isa-v207-instructions,+power8-vector,+vsx,-aix-shared-lib-tls-model-opt,-aix-small-local-dynamic-tls,-aix-small-local-exec-tls,-isa-v30-instructions,-power9-vector,-privileged,-quadword-atomics,-rop-protect,-spe" }
attributes #6 = { nounwind allocsize(0) }
attributes #7 = { nounwind }
attributes #8 = { noreturn nounwind }
attributes #9 = { cold noreturn nounwind }

!llvm.dbg.cu = !{!2}
!llvm.module.flags = !{!40, !41, !42, !43, !44, !45, !46}
!llvm.ident = !{!47}

!0 = !DIGlobalVariableExpression(var: !1, expr: !DIExpression())
!1 = distinct !DIGlobalVariable(name: "x", scope: !2, file: !3, line: 10, type: !20, isLocal: false, isDefinition: true)
!2 = distinct !DICompileUnit(language: DW_LANG_C11, file: !3, producer: "Debian clang version 19.1.7 (3+b1)", isOptimized: false, runtimeVersion: 0, emissionKind: FullDebug, retainedTypes: !4, globals: !17, splitDebugInlining: false, nameTableKind: None)
!3 = !DIFile(filename: "benchmarks/ck/ticketlock.c", directory: "/opt/dat3m", checksumkind: CSK_MD5, checksum: "2e42b97c575f8696a63db17614240b11")
!4 = !{!5, !6, !14, !16}
!5 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: null, size: 64)
!6 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !7, size: 64)
!7 = !DIDerivedType(tag: DW_TAG_typedef, name: "ck_spinlock_ticket_t", file: !8, line: 195, baseType: !9)
!8 = !DIFile(filename: "ck/include/spinlock/ticket.h", directory: "/opt", checksumkind: CSK_MD5, checksum: "c308b76e8f50dc3a0a4f98ae540c37c4")
!9 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "ck_spinlock_ticket", file: !8, line: 191, size: 64, elements: !10)
!10 = !{!11, !13}
!11 = !DIDerivedType(tag: DW_TAG_member, name: "next", scope: !9, file: !8, line: 192, baseType: !12, size: 32)
!12 = !DIBasicType(name: "unsigned int", size: 32, encoding: DW_ATE_unsigned)
!13 = !DIDerivedType(tag: DW_TAG_member, name: "position", scope: !9, file: !8, line: 193, baseType: !12, size: 32, offset: 32)
!14 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !15, size: 64)
!15 = !DIDerivedType(tag: DW_TAG_const_type, baseType: !12)
!16 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !12, size: 64)
!17 = !{!0, !18, !21, !27, !32, !38}
!18 = !DIGlobalVariableExpression(var: !19, expr: !DIExpression())
!19 = distinct !DIGlobalVariable(name: "y", scope: !2, file: !3, line: 10, type: !20, isLocal: false, isDefinition: true)
!20 = !DIBasicType(name: "int", size: 32, encoding: DW_ATE_signed)
!21 = !DIGlobalVariableExpression(var: !22, expr: !DIExpression())
!22 = distinct !DIGlobalVariable(scope: null, file: !3, line: 50, type: !23, isLocal: true, isDefinition: true)
!23 = !DICompositeType(tag: DW_TAG_array_type, baseType: !24, size: 248, elements: !25)
!24 = !DIBasicType(name: "char", size: 8, encoding: DW_ATE_unsigned_char)
!25 = !{!26}
!26 = !DISubrange(count: 31)
!27 = !DIGlobalVariableExpression(var: !28, expr: !DIExpression())
!28 = distinct !DIGlobalVariable(scope: null, file: !3, line: 50, type: !29, isLocal: true, isDefinition: true)
!29 = !DICompositeType(tag: DW_TAG_array_type, baseType: !24, size: 216, elements: !30)
!30 = !{!31}
!31 = !DISubrange(count: 27)
!32 = !DIGlobalVariableExpression(var: !33, expr: !DIExpression())
!33 = distinct !DIGlobalVariable(scope: null, file: !3, line: 50, type: !34, isLocal: true, isDefinition: true)
!34 = !DICompositeType(tag: DW_TAG_array_type, baseType: !35, size: 88, elements: !36)
!35 = !DIDerivedType(tag: DW_TAG_const_type, baseType: !24)
!36 = !{!37}
!37 = !DISubrange(count: 11)
!38 = !DIGlobalVariableExpression(var: !39, expr: !DIExpression())
!39 = distinct !DIGlobalVariable(name: "ticket_lock", scope: !2, file: !3, line: 11, type: !6, isLocal: false, isDefinition: true)
!40 = !{i32 7, !"Dwarf Version", i32 5}
!41 = !{i32 2, !"Debug Info Version", i32 3}
!42 = !{i32 1, !"wchar_size", i32 4}
!43 = !{i32 8, !"PIC Level", i32 2}
!44 = !{i32 7, !"PIE Level", i32 2}
!45 = !{i32 7, !"uwtable", i32 2}
!46 = !{i32 7, !"frame-pointer", i32 2}
!47 = !{!"Debian clang version 19.1.7 (3+b1)"}
!48 = distinct !DISubprogram(name: "run", scope: !3, file: !3, line: 13, type: !49, scopeLine: 14, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !2, retainedNodes: !51)
!49 = !DISubroutineType(types: !50)
!50 = !{!5, !5}
!51 = !{}
!52 = !DILocalVariable(name: "arg", arg: 1, scope: !48, file: !3, line: 13, type: !5)
!53 = !DILocation(line: 13, column: 17, scope: !48)
!54 = !DILocation(line: 16, column: 29, scope: !48)
!55 = !DILocation(line: 16, column: 5, scope: !48)
!56 = !DILocation(line: 18, column: 6, scope: !48)
!57 = !DILocation(line: 19, column: 6, scope: !48)
!58 = !DILocation(line: 21, column: 31, scope: !48)
!59 = !DILocation(line: 21, column: 5, scope: !48)
!60 = !DILocation(line: 23, column: 5, scope: !48)
!61 = distinct !DISubprogram(name: "ck_spinlock_ticket_lock", scope: !8, file: !8, line: 222, type: !62, scopeLine: 223, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2, retainedNodes: !51)
!62 = !DISubroutineType(types: !63)
!63 = !{null, !64}
!64 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !9, size: 64)
!65 = !DILocalVariable(name: "ticket", arg: 1, scope: !61, file: !8, line: 222, type: !64)
!66 = !DILocation(line: 222, column: 52, scope: !61)
!67 = !DILocalVariable(name: "request", scope: !61, file: !8, line: 224, type: !12)
!68 = !DILocation(line: 224, column: 15, scope: !61)
!69 = !DILocation(line: 227, column: 28, scope: !61)
!70 = !DILocation(line: 227, column: 36, scope: !61)
!71 = !DILocation(line: 227, column: 12, scope: !61)
!72 = !DILocation(line: 227, column: 10, scope: !61)
!73 = !DILocation(line: 234, column: 2, scope: !61)
!74 = !DILocation(line: 234, column: 9, scope: !61)
!75 = !DILocation(line: 234, column: 47, scope: !61)
!76 = !DILocation(line: 234, column: 44, scope: !61)
!77 = !DILocation(line: 235, column: 3, scope: !61)
!78 = distinct !{!78, !73, !79, !80}
!79 = !DILocation(line: 235, column: 15, scope: !61)
!80 = !{!"llvm.loop.mustprogress"}
!81 = !DILocation(line: 237, column: 2, scope: !61)
!82 = !DILocation(line: 238, column: 2, scope: !61)
!83 = distinct !DISubprogram(name: "ck_spinlock_ticket_unlock", scope: !8, file: !8, line: 271, type: !62, scopeLine: 272, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2, retainedNodes: !51)
!84 = !DILocalVariable(name: "ticket", arg: 1, scope: !83, file: !8, line: 271, type: !64)
!85 = !DILocation(line: 271, column: 54, scope: !83)
!86 = !DILocalVariable(name: "update", scope: !83, file: !8, line: 273, type: !12)
!87 = !DILocation(line: 273, column: 15, scope: !83)
!88 = !DILocation(line: 275, column: 2, scope: !83)
!89 = !DILocation(line: 282, column: 11, scope: !83)
!90 = !DILocation(line: 282, column: 9, scope: !83)
!91 = !DILocation(line: 283, column: 2, scope: !83)
!92 = !DILocation(line: 284, column: 2, scope: !83)
!93 = distinct !DISubprogram(name: "main", scope: !3, file: !3, line: 26, type: !94, scopeLine: 27, spFlags: DISPFlagDefinition, unit: !2, retainedNodes: !51)
!94 = !DISubroutineType(types: !95)
!95 = !{!20}
!96 = !DILocalVariable(name: "threads", scope: !93, file: !3, line: 28, type: !97)
!97 = !DICompositeType(tag: DW_TAG_array_type, baseType: !98, size: 192, elements: !101)
!98 = !DIDerivedType(tag: DW_TAG_typedef, name: "pthread_t", file: !99, line: 27, baseType: !100)
!99 = !DIFile(filename: "/usr/powerpc64le-linux-gnu/include/bits/pthreadtypes.h", directory: "", checksumkind: CSK_MD5, checksum: "8e06fe5d0f3f3d4ee6a7a8929dd2b809")
!100 = !DIBasicType(name: "unsigned long", size: 64, encoding: DW_ATE_unsigned)
!101 = !{!102}
!102 = !DISubrange(count: 3)
!103 = !DILocation(line: 28, column: 15, scope: !93)
!104 = !DILocalVariable(name: "i", scope: !93, file: !3, line: 29, type: !20)
!105 = !DILocation(line: 29, column: 9, scope: !93)
!106 = !DILocation(line: 31, column: 43, scope: !93)
!107 = !DILocation(line: 31, column: 17, scope: !93)
!108 = !DILocation(line: 32, column: 29, scope: !93)
!109 = !DILocation(line: 32, column: 5, scope: !93)
!110 = !DILocation(line: 34, column: 12, scope: !111)
!111 = distinct !DILexicalBlock(scope: !93, file: !3, line: 34, column: 5)
!112 = !DILocation(line: 34, column: 10, scope: !111)
!113 = !DILocation(line: 34, column: 17, scope: !114)
!114 = distinct !DILexicalBlock(scope: !111, file: !3, line: 34, column: 5)
!115 = !DILocation(line: 34, column: 19, scope: !114)
!116 = !DILocation(line: 34, column: 5, scope: !111)
!117 = !DILocation(line: 36, column: 37, scope: !118)
!118 = distinct !DILexicalBlock(scope: !119, file: !3, line: 36, column: 13)
!119 = distinct !DILexicalBlock(scope: !114, file: !3, line: 35, column: 5)
!120 = !DILocation(line: 36, column: 29, scope: !118)
!121 = !DILocation(line: 36, column: 13, scope: !118)
!122 = !DILocation(line: 36, column: 58, scope: !118)
!123 = !DILocation(line: 36, column: 13, scope: !119)
!124 = !DILocation(line: 38, column: 13, scope: !125)
!125 = distinct !DILexicalBlock(scope: !118, file: !3, line: 37, column: 9)
!126 = !DILocation(line: 40, column: 5, scope: !119)
!127 = !DILocation(line: 34, column: 32, scope: !114)
!128 = !DILocation(line: 34, column: 5, scope: !114)
!129 = distinct !{!129, !116, !130, !80}
!130 = !DILocation(line: 40, column: 5, scope: !111)
!131 = !DILocation(line: 42, column: 12, scope: !132)
!132 = distinct !DILexicalBlock(scope: !93, file: !3, line: 42, column: 5)
!133 = !DILocation(line: 42, column: 10, scope: !132)
!134 = !DILocation(line: 42, column: 17, scope: !135)
!135 = distinct !DILexicalBlock(scope: !132, file: !3, line: 42, column: 5)
!136 = !DILocation(line: 42, column: 19, scope: !135)
!137 = !DILocation(line: 42, column: 5, scope: !132)
!138 = !DILocation(line: 44, column: 34, scope: !139)
!139 = distinct !DILexicalBlock(scope: !140, file: !3, line: 44, column: 13)
!140 = distinct !DILexicalBlock(scope: !135, file: !3, line: 43, column: 5)
!141 = !DILocation(line: 44, column: 26, scope: !139)
!142 = !DILocation(line: 44, column: 13, scope: !139)
!143 = !DILocation(line: 44, column: 44, scope: !139)
!144 = !DILocation(line: 44, column: 13, scope: !140)
!145 = !DILocation(line: 46, column: 13, scope: !146)
!146 = distinct !DILexicalBlock(scope: !139, file: !3, line: 45, column: 9)
!147 = !DILocation(line: 48, column: 5, scope: !140)
!148 = !DILocation(line: 42, column: 32, scope: !135)
!149 = !DILocation(line: 42, column: 5, scope: !135)
!150 = distinct !{!150, !137, !151, !80}
!151 = !DILocation(line: 48, column: 5, scope: !132)
!152 = !DILocation(line: 50, column: 5, scope: !153)
!153 = distinct !DILexicalBlock(scope: !154, file: !3, line: 50, column: 5)
!154 = distinct !DILexicalBlock(scope: !93, file: !3, line: 50, column: 5)
!155 = !DILocation(line: 50, column: 5, scope: !154)
!156 = !DILocation(line: 52, column: 10, scope: !93)
!157 = !DILocation(line: 52, column: 5, scope: !93)
!158 = !DILocation(line: 54, column: 5, scope: !93)
!159 = distinct !DISubprogram(name: "ck_spinlock_ticket_init", scope: !8, file: !8, line: 200, type: !62, scopeLine: 201, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2, retainedNodes: !51)
!160 = !DILocalVariable(name: "ticket", arg: 1, scope: !159, file: !8, line: 200, type: !64)
!161 = !DILocation(line: 200, column: 52, scope: !159)
!162 = !DILocation(line: 203, column: 2, scope: !159)
!163 = !DILocation(line: 203, column: 10, scope: !159)
!164 = !DILocation(line: 203, column: 15, scope: !159)
!165 = !DILocation(line: 204, column: 2, scope: !159)
!166 = !DILocation(line: 204, column: 10, scope: !159)
!167 = !DILocation(line: 204, column: 19, scope: !159)
!168 = !DILocation(line: 205, column: 2, scope: !159)
!169 = !DILocation(line: 207, column: 2, scope: !159)
!170 = distinct !DISubprogram(name: "ck_pr_faa_uint", scope: !171, file: !171, line: 329, type: !172, scopeLine: 329, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2, retainedNodes: !51)
!171 = !DIFile(filename: "ck/include/gcc/ppc/ck_pr.h", directory: "/opt", checksumkind: CSK_MD5, checksum: "fa9350cbb5c8cc386a29ef93d7cb3fc7")
!172 = !DISubroutineType(types: !173)
!173 = !{!12, !16, !12}
!174 = !DILocalVariable(name: "target", arg: 1, scope: !170, file: !171, line: 329, type: !16)
!175 = !DILocation(line: 329, column: 1, scope: !170)
!176 = !DILocalVariable(name: "delta", arg: 2, scope: !170, file: !171, line: 329, type: !12)
!177 = !DILocalVariable(name: "previous", scope: !170, file: !171, line: 329, type: !12)
!178 = !DILocalVariable(name: "r", scope: !170, file: !171, line: 329, type: !12)
!179 = !{i64 2147753041}
!180 = distinct !DISubprogram(name: "ck_pr_md_load_uint", scope: !171, file: !171, line: 115, type: !181, scopeLine: 115, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2, retainedNodes: !51)
!181 = !DISubroutineType(types: !182)
!182 = !{!12, !14}
!183 = !DILocalVariable(name: "target", arg: 1, scope: !180, file: !171, line: 115, type: !14)
!184 = !DILocation(line: 115, column: 1, scope: !180)
!185 = !DILocalVariable(name: "r", scope: !180, file: !171, line: 115, type: !12)
!186 = !{i64 2147723179}
!187 = distinct !DISubprogram(name: "ck_pr_stall", scope: !171, file: !171, line: 55, type: !188, scopeLine: 56, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2)
!188 = !DISubroutineType(types: !189)
!189 = !{null}
!190 = !DILocation(line: 58, column: 2, scope: !187)
!191 = !{i64 225407}
!192 = !DILocation(line: 60, column: 2, scope: !187)
!193 = distinct !DISubprogram(name: "ck_pr_fence_lock", scope: !194, file: !194, line: 122, type: !188, scopeLine: 122, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2)
!194 = !DIFile(filename: "ck/include/ck_pr.h", directory: "/opt", checksumkind: CSK_MD5, checksum: "a04525ce1c6aca0c6489b709b33f6356")
!195 = !DILocation(line: 122, column: 1, scope: !193)
!196 = distinct !DISubprogram(name: "ck_pr_fence_strict_lock", scope: !171, file: !171, line: 89, type: !188, scopeLine: 89, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2)
!197 = !DILocation(line: 89, column: 1, scope: !196)
!198 = !{i64 2147721006}
!199 = distinct !DISubprogram(name: "ck_pr_fence_unlock", scope: !194, file: !194, line: 123, type: !188, scopeLine: 123, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2)
!200 = !DILocation(line: 123, column: 1, scope: !199)
!201 = distinct !DISubprogram(name: "ck_pr_md_store_uint", scope: !171, file: !171, line: 141, type: !202, scopeLine: 141, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2, retainedNodes: !51)
!202 = !DISubroutineType(types: !203)
!203 = !{null, !16, !12}
!204 = !DILocalVariable(name: "target", arg: 1, scope: !201, file: !171, line: 141, type: !16)
!205 = !DILocation(line: 141, column: 1, scope: !201)
!206 = !DILocalVariable(name: "v", arg: 2, scope: !201, file: !171, line: 141, type: !12)
!207 = !{i64 2147726119}
!208 = distinct !DISubprogram(name: "ck_pr_fence_strict_unlock", scope: !171, file: !171, line: 90, type: !188, scopeLine: 90, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2)
!209 = !DILocation(line: 90, column: 1, scope: !208)
!210 = !{i64 2147721208}
!211 = distinct !DISubprogram(name: "ck_pr_barrier", scope: !212, file: !212, line: 37, type: !188, scopeLine: 38, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2)
!212 = !DIFile(filename: "ck/include/gcc/ck_pr.h", directory: "/opt", checksumkind: CSK_MD5, checksum: "6bd985a96b46842a406b2123a32bcf68")
!213 = !DILocation(line: 40, column: 2, scope: !211)
!214 = !{i64 271866}
!215 = !DILocation(line: 41, column: 2, scope: !211)
