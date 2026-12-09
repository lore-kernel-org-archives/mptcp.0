Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796808871;
	b=o3HAF5MEJ+iJmooh2DOn3f3LK8eJ2jNcLMg1+9LnsQJDqIMKXm+3DOadAGyvD1/JO3k8
	 b+K2g1jS34B8s4NR0wlLYFek77hXECHZRlHMj82h1QBS5r6531SVIK6cfef97ps80ZbSA
	 VYz9s7UHXMIVf6NanjbJOpDryzFPTCIiKG095rW1UYJtdZUZPDHK+p0JXwVYSa6wk8/mP
	 RRwLiY8vgOPfxHgUwHHcawczAZOhydz7UCsTsnrLUXmgQe1H6PJgX6CJaCtoRCaXhQ1yw
	 zPNBe9DFssexHHJqpEFGBfGmFCWdlxWohrXgAwu1wZAvRfkaa6YBxWODV6ATD/JJJYw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796808871;
	h=Received:DKIM-Signature:From:To:Subject:Date:Message-ID:X-Mailer:
	 MIME-Version:Content-Transfer-Encoding;
	bh=c+Wdz3/KQcYTxWyVfSUUWqtsRv4fuYcaxoAcF+/Xsko=;
	b=rD1rPx5eg5n07Y30hOpZeD4e0or63owmvXSfM7ZHB0I2C1+J2EvEiFmx+8hY+4CMP7Cr
	 FESukwmdm20fAiYAvTfHIyjendCKAME7NsRThXxRR/BeLlcI9R1jpQwPr8YU6yEdz7gtq
	 kJj5kq5lsnR8KqBQRoj0VNwXS7f5gcdBj81wpOczj9AGxGgrOvOAA59d7qCtH13JzvDok
	 V4UnALF5Lofn7hshaMCdUZZguaPy+ChzNf5D4wImsSfDyNdtFZ2XbCy6ZVEzl1aGYWuoh
	 LqLAwQJ201otdG/99dB5JRYgyhQI7R9Vu6e6YQqRFUbR2lIlq4FmdIjMlvhZfvvSdFw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=CclOB7tp;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2E43D606A31D
	for <mptcp@lists.linux.dev>; Wed,  9 Dec 2026 09:34:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=CclOB7tp
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 0F7F31F00936
	for <mptcp@lists.linux.dev>; Wed,  9 Dec 2026 09:34:29 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796808870;
	bh=c+Wdz3/KQcYTxWyVfSUUWqtsRv4fuYcaxoAcF+/Xsko=;
	h=From:To:Subject:Date;
	b=CclOB7tp6jBrO1wEmfeaGoRgIZFHupUlYozwwL8U5iu+9jdIisJLUd+MY/JRW/1iy
	 5kPhIuADHIceY24p1wYvNwSOg5DdJSEy4CdNiF8oP1dXMJkYi/qoczBUsSwsI8P2e/
	 5kCHqq+xkkNJrOLqr1C6ChC0nIWFIY1jbRRTn+sA3AR74RNo/DtBcVK2uwiJR5DP9P
	 M1RKbO+8nJPFWwg8rxIT4MqdLSycSxqJE21HGp9f2ke6MMSwYWEKM/yXSmToeMgrDy
	 F+UWLMXpG6oU115nQbL3rw7ZdxSnl76UsgpYvFFGY36SrfHwZB+XRUexaqINX4ZzES
	 j0XB/sWq4JyrQ==
From: Geliang Tang <geliang@kernel.org>
To: mptcp@lists.linux.dev
Subject: [PATCH mptcp-next v14 00/11] mptcp: add MSG_ZEROCOPY support
Date: Wed,  9 Dec 2026 17:34:16 +0800
Message-ID: <cover.1796808587.git.tanggeliang@kylinos.cn>
X-Mailer: git-send-email 2.55.0
X-Mailing-List: mptcp@lists.linux.dev
List-Id: <mptcp.lists.linux.dev>
List-Post: <mailto:mptcp@lists.linux.dev>
List-Help: <mailto:mptcp+help@lists.linux.dev>
List-Subscribe: <mailto:mptcp+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:mptcp+unsubscribe@lists.linux.dev>
List-Owner: <mailto:mptcp+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

From: Geliang Tang <tanggeliang@kylinos.cn>

This series adds MSG_ZEROCOPY support for MPTCP sockets, allowing
userspace to transmit data without intermediate kernel copies, and
provides corresponding selftests to exercise the new path.

v14:
 - new patch 5: widen data frag fields to u32. v13 patches 5-10
   become 6-11.
 - patch 6:
   - batch GUP, one dfrag per folio run, folio_put_refs().
   - drop the U16_MAX clamp and the large-page downgrade.
   - charge only overhead to protocol memory, reduce sk_wmem_queued
     on partial acks.
   - refuse skb reuse when pure state disagrees with NETIF_F_SG.
   - drop the send-side zerocopy clear, the stack reports COPIED.
   - reuse the tail dfrag's ubuf across sendmsg calls.
 - patch 8: probe exits 4 only for missing features, other errors
   fail. Run the sg off round for TCP too.
 - patch 9: drop kallsyms/caller-ns probes, check ip tool, cd to the
   script dir, run TCP before MPTCP, per-run TAP output.
 - patch 11: read RECVERR from the subflow. MP_JOIN errors are
   dropped, not kept.

v13:
 - new patches 2, 9, 10.
 - patch 5, address the AI review comments:
   - check NETIF_F_SG in zc: non-SG subflows schedule memory and
     report SO_EE_CODE_ZEROCOPY_COPIED.
   - compare skb_zcopy(skb) with dfrag->ubuf in the reuse check.
   - use __skb_can_coalesce_netmem() (patch 4) to coalesce
     contiguous zerocopy slices.
   - pair sk_wmem_schedule() with sk_mem_charge(), uncharge in
     dfrag_clear().
   - simplify the fastopen check, drop the unused ubuf parameter.
   - commit message: add downgrade cases, U16_MAX clamp and
     accounting rules.
 - patches 7-8 update selftests.
 - https://patchwork.kernel.org/project/mptcp/cover/cover.1796798997.git.tanggeliang@kylinos.cn/

v12:
 - patch 3:
   Add 'truesize' variable to unify skb memory accounting - use PAGE_SIZE
   only for new zerocopy frags, otherwise use copy length.
   Moved tcp_wmem_schedule() inside 'if (!dfrag->ubuf)' block, eliminating
   the zerocopy fallback clearing path.
   Changed skb_zcopy_set() to unconditional call; PURE_ZEROCOPY flag and
   zc set only when NETIF_F_SG is supported.
   Added sk_wmem_schedule() check in mptcp_sendmsg_zerocopy_iter() to
   prevent memory limit bypass.
   Extended MSG_FASTOPEN condition with inet_test_bit(DEFER_CONNECT) to
   cover deferred connect path.
 - patch 6:
   Split MPTCP capability probe into separate IPv4 and IPv6 checks with
   individual SKIP messages.
 - patch 7:
   Simplified msg_zerocopy.sh wrapper by removing local capability check.
 - https://patchwork.kernel.org/project/mptcp/cover/cover.1796019473.git.tanggeliang@kylinos.cn/

v11:
- patch 3:
  Simplified tcp_wmem_schedule handling by calling it only for non-zerocopy
  dfrags, eliminating the NETIF_F_SG fallback path that cleared zerocopy
  via uarg_to_msgzc()->zerocopy = 0.
  Pass zc ? ubuf : NULL to mptcp_sendmsg_fastopen instead of always passing
  ubuf.
- patch 7:
  Added MPTCP zerocopy support check to msg_zerocopy.sh wrapper script
  before executing the net selftest.
  Added ../msg_zerocopy.sh to TEST_INCLUDES for out-of-tree builds.
  Added CONFIG_DUMMY=y to config file.
- https://patchwork.kernel.org/project/mptcp/cover/cover.1795783388.git.tanggeliang@kylinos.cn/

v10:
- patch 3:
  Refactored tcp_wmem_schedule error handling to eliminate duplicate
  tcp_remove_empty_skb() calls by consolidating the error path.
  Added NETIF_F_SG capability check to disable zerocopy when scatter-gather
  is not supported.
  Added PAGE_SIZE > U16_MAX + 1 check to disable zerocopy on large-page
  architectures.
  Changed memory accounting to use a local zc flag instead of calling
  skb_zcopy_pure() directly.
  Removed sk_wmem_schedule check for zerocopy dfrag allocation path.
- patch 5:
  Added MPTCP mentions in additional documentation sections (error format
  and loopback implementation).
- patch 6:
  Added check_mptcp_support() helper to probe MPTCP and zerocopy support
  before running tests.
  Added "check" test option for capability detection.
  Improved shell script to conditionally run MPTCP tests based on support
  detection.
  Reordered protocol list in usage message.
- patch 7:
  Changed msg_zerocopy.sh from a symlink to a proper script that sources
  mptcp_lib.sh and calls mptcp_lib_check_mptcp before executing the net
  selftest.
  Added CONFIG_DUMMY=y to config file.
  Changed Makefile to use $(LINK.c) instead of $(CC) for proper linking.
- https://patchwork.kernel.org/project/mptcp/cover/cover.1795753727.git.tanggeliang@kylinos.cn/

v9:
- drop "ipv4: fix uninitialized memory in zerocopy cmsg".
- patch 3:
  The dfrag memory accounting now uses PAGE_SIZE for zerocopy dfrags
  instead of the actual data length, and sk_wmem_schedule checks are
  skipped for zerocopy paths.
  A page reference leak was fixed when iov_iter_get_pages2 returns zero.
  mptcp_sendmsg_fastopen helper now accepts and forwards the ubuf
  parameter.
  Error handling has been improved by using uarg_to_msgzc()->zerocopy = 0
  instead of net_zcopy_put_abort, and the success path now checks ubuf
  directly rather than the zc flag.
  Additionally, MSG_FASTOPEN flag clearing is handled separately from the
  SOCK_ZEROCOPY check.
- patch 4:
  mptcp_setsockopt_sol_socket_zerocopy helper now increments the setsockopt
  sequence counter and iterates through all subflows, setting SOCK_ZEROCOPY
  on each one and updating their setsockopt_seq values.
  Additionally, sync_socket_options has been updated to synchronize the
  SOCK_ZEROCOPY flag to keep subflows consistent with the msk.
- patch 5:
  Documentation has been updated to reflect MPTCP support in the
  msg_zerocopy guide.
- patch 6:
  add mptcp support for selftests msg_zerocopy.c.
- https://patchwork.kernel.org/project/mptcp/cover/cover.1795591278.git.tanggeliang@kylinos.cn/

v8:
- Add pg_off + pg_len overflow check in mptcp_sendmsg_zerocopy_iter() to
  cap the sum at U16_MAX, preventing silent wraparound in dfrag->offset
  during partial ACK processing.
- Reorder kzalloc_obj() before sk_wmem_schedule() to eliminate erroneous
  sk_forward_alloc_add() on allocation failure path.
- Update caller to handle -EAGAIN/-ENOMEM by jumping to wait_for_memory,
  preserving blocking socket semantics.
- Refactor wait_for_completions_zc() to use clock_gettime(CLOCK_MONOTONIC)
  instead of loop counter, preventing premature exit when poll() returns
  immediately after shut_wr().
- Add retry loop in do_sendmsg_zc() to handle short writes from
  sendmsg(MSG_ZEROCOPY).
- Skip wait_for_completions_zc() when size is 0 to avoid 5-second stall on
  MPTFO transfers.
- https://patchwork.kernel.org/project/mptcp/cover/cover.1795421388.git.tanggeliang@kylinos.cn/

v7:
- Add the pg_len / pg_off defensive truncation directly inside
  mptcp_sendmsg_zerocopy_iter() (the new helper in patch 5). When
  iov_iter_get_pages2() returns more than U16_MAX bytes, the excess
  is reverted from the iov_iter so the next iteration picks it up
  cleanly. When the page offset exceeds U16_MAX (on 256KB-page
  kernels like PowerPC and Hexagon), the call returns -EFAULT
  instead of silently truncating. The non-zerocopy path is left
  untouched.
- Refactor mptcp_sendmsg_zerocopy_iter() to return the per-iteration
  byte count as ssize_t so the caller can simply accumulate via
  copied += ret; this drops a ssize_t *copied out-parameter.
- Clean up and fix the zerocopy completion path in mptcp_connect.c
- https://patchwork.kernel.org/project/mptcp/cover/cover.1784260668.git.tanggeliang@kylinos.cn/

v6:
- Add patch 2 to widen offset field in struct mptcp_data_frag from u16 to
  u32 to support page sizes up to 4GB on architectures with large page
  sizes (256KB on PowerPC and Hexagon). This prevents offset wrap-around
  when page fragment offset exceeds 65535.
- Add patch 5 to fix uninitialized memory leak in IPv4 error queue
  handling for zerocopy completion notifications. Add early check for
  SO_EE_ORIGIN_ZEROCOPY in ipv4_datagram_support_cmsg() to prevent
  reading uninitialized memory from ip_hdr(skb)->saddr.
- Refactor zerocopy completion notification draining logic in selftests.
  Extract process_zc_cmsg() helper to process individual control messages.
  Extract drain_errqueue() helper to handle error queue draining.
  Simplify wait_for_zc_completions() main loop from 6 levels to 3 levels.
  Move variables to their actual usage scope for better maintainability.
- Use batched polling (200ms intervals with 5s total timeout) to drain
  completion notifications for large transfers that may generate multiple
  completion events.
- Parse error queue messages to verify all sent data has been ACKed before
  breaking the completion loop.
- Reset msg_controllen each iteration of the inner reap loop to prevent
  truncation of control messages.
- Use >= instead of > in the MPTFO size adjustment so file_size reaches 0
  when the whole file is sent via fast open.
- https://patchwork.kernel.org/project/mptcp/cover/cover.1784188064.git.tanggeliang@kylinos.cn/

v5:
- A new patch to align struct mptcp_data_frag to 8 bytes on 32-bit.
- Prevent coalescing of dfrags with different ubuf instances into the same
  subflow skb to avoid premature completion notifications.
- Return -EFAULT instead of -EAGAIN when iov_iter_get_pages2() returns 0
  to properly signal iterator exhaustion.
- Account for dfrag metadata overhead in sk_wmem_queued_add() to prevent
  bypassing socket memory limits.
- Widen data_len field from u16 to u32 to prevent truncation on 64KB-page
  kernels (ARM64, PPC64).
- In selftests, use batched polling (200ms intervals with 5s total timeout)
  to drain completion notifications for large transfers that may generate
  multiple completion events.
- https://patchwork.kernel.org/project/mptcp/cover/cover.1784113088.git.tanggeliang@kylinos.cn/

v4:
- two more cleanups, patch 2 and patch 7.
- net/mptcp/protocol.c, mptcp_sendmsg_frag(): pull the type-mismatch
  check out of the if (can_coalesce) block and use the standard
  skb_zcopy_pure() helper; mptcp_sendmsg_zerocopy_iter() now
  calls iov_iter_revert() before put_page() in the kzalloc failure
  path so a retry starts from the same iterator offset.
- tools/testing/selftests/net/mptcp/mptcp_connect.c, copyfd_io_zc():
  reset msg_controllen each iteration of the inner reap loop using a
  do {} while block; use >= instead of > in the MPTFO size
  adjustment so file_size reaches 0 when the whole file is sent via
  fast open.
- https://patchwork.kernel.org/project/mptcp/cover/cover.1783992745.git.tanggeliang@kylinos.cn/

v3:
- Force fresh skb when mixing zerocopy and kernel-copy fragments.
- Simplify zero-copy availability check by using SOCK_ZEROCOPY flag
  directly.
- Validate SO_ZEROCOPY value in setsockopt and avoid affecting
  fallback subflow.
- In selftests, drain MPTFO partial data, use poll+recvmsg for completion
  notifications with timeout, and verify getsockopt round-trip.
- https://patchwork.kernel.org/project/mptcp/cover/cover.1783913332.git.tanggeliang@kylinos.cn/

v2:
- patch 2, never mix PURE_ZEROCOPY frags with kernel-copy frags in the
  same skb; handle fallback, return values.
- patch 3, a new patch to handle SO_ZEROCOPY in setsockopt.
- patch 4, set SO_ZEROCOPY, handle listen_mode, error queue.
- https://patchwork.kernel.org/project/mptcp/cover/cover.1783821830.git.tanggeliang@kylinos.cn/

v1:
- https://patchwork.kernel.org/project/mptcp/cover/cover.1783774784.git.tanggeliang@kylinos.cn/

Geliang Tang (11):
  mptcp: use local variable tp in sendmsg_frag
  mptcp: use local variable subflow in sendmsg_frag
  mptcp: remove redundant orig_offset in carve_data_frag
  skbuff: factor out __skb_can_coalesce_netmem()
  mptcp: widen data frag fields to u32
  mptcp: add MSG_ZEROCOPY support
  mptcp: handle SO_ZEROCOPY in setsockopt
  selftests: net: msg_zerocopy: add MPTCP support
  selftests: mptcp: cover msg_zerocopy test
  mptcp: drop redundant wakeup after errqueue splice
  mptcp: forward ICMP errors to the msk error queue

 Documentation/networking/mptcp.rst            |   5 +
 Documentation/networking/msg_zerocopy.rst     |   8 +-
 include/linux/skbuff.h                        |  19 +-
 net/mptcp/protocol.c                          | 294 ++++++++++++++----
 net/mptcp/protocol.h                          |   7 +-
 net/mptcp/sockopt.c                           |  30 +-
 tools/testing/selftests/net/mptcp/.gitignore  |   1 +
 tools/testing/selftests/net/mptcp/Makefile    |   7 +-
 tools/testing/selftests/net/mptcp/config      |   1 +
 .../selftests/net/mptcp/msg_zerocopy.sh       |  35 +++
 tools/testing/selftests/net/msg_zerocopy.c    |  33 ++
 tools/testing/selftests/net/msg_zerocopy.sh   |  48 ++-
 12 files changed, 411 insertions(+), 77 deletions(-)
 create mode 100755 tools/testing/selftests/net/mptcp/msg_zerocopy.sh

-- 
2.55.0

