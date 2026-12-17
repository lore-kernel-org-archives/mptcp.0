Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797505727;
	b=atiKJqta2w8N2sN3ghORjs0j0gfvmPGjhLRX1LjpPaqG8AXtmx+r/NB0lqk0c8N6fKga
	 10U7CpdpTlccIOwmDiyao6dX2wRxLnsGgfVqMWQtF7M+z07EQ6Y8M9ErwsDrJcwaduWgl
	 5ksfXyBC51DjUDYozDUMZiiJkWPurUnEoxHRHG3/Av9wNy+g+cTpwypGdg5isW5c16rFF
	 KE2U/T9K6X0XjMuYgsusDH0jn90DX5L0HHVLYsdz52PeuN2zBoFhsgLONE4ifdvynPiCT
	 GTiFZSnsze8Nqx2bS6UDpNowIby9DDMFtlkXjnSk8C2YaUApYpOCgZQA5CIymLcHKTQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797505727;
	h=Received:DKIM-Signature:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=z8llj4Xlkp/MKIBb4PDznFHYQ5D8dA3lnFgF37XxUIE=;
	b=5SVgHLXYC8E9dyd1OVqbgv8GahP00o9GrKq+DQ372iEN1ycZo13VHH2Q5IDLD+nURduz
	 QGPDIB04hgDGwS9qiyugS8voLwSFtSJCDwlZ3Kb0Nceo0fiAzYRM0SaDd5feDCwwAhrB5
	 6XhbuEobIp+zf2neORyxIT8oXMavopgseM7rgJVEC/qGrWenknj9wAjspBrBR23sEb/Su
	 z+FCMgaIa5FFtY+0Sijqdi6WnN+8SAJRHUx+UemFmQR6oxUuO2g3j13hgSoLeUSxi/TW4
	 5rz1Tc9OSnR1dpiyCdWo19bMbSP3z5g/f0mdA9wqwMdGDkbWnxUcv6V39+GjZzqNwsA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=J9YhR9VW;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2C517606A32C
	for <mptcp@lists.linux.dev>; Thu, 17 Dec 2026 11:08:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=J9YhR9VW
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 19A2E1F00936;
	Thu, 17 Dec 2026 11:08:45 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797505726;
	bh=z8llj4Xlkp/MKIBb4PDznFHYQ5D8dA3lnFgF37XxUIE=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc;
	b=J9YhR9VWuR5IG9AtTVf0yjYjAQB1Wy1zJxO9+65p7fcmnYmuP2fFvnRkyiuUHbCBR
	 dp4BUEi47rr6HIaa/Bvq7L2nudVOg121YvcaNURcoEOabH05Kz6oRBdb2oaTEIzuC7
	 yXoYaI8sYiEyuhuB61G/N31WSwORfW8jEGFDOtMoMw1PzYLEuj8y51KeEdC2tXP3Om
	 SMjG/YjfQg+b9TiptSNSeODxWDXONqjdv4k0zzGkCp36yhNmAdgbqFl3kznTZwQ8I1
	 0p7yg6kc5/JdO2HVMzlhgEtxa09O2ezYR9TFy/BQ0ENEXT9yr5ZX9X7K6Daq7CZbm2
	 UvsasLH578yCw==
From: "Matthieu Baerts (NGI0)" <matttbe@kernel.org>
Date: Thu, 17 Dec 2026 12:08:30 +0100
Subject: [PATCH mptcp-next v4 6/6] mptcp: pm: kernel: avoid
 mptcp_pm_is_userspace checks
X-Mailing-List: mptcp@lists.linux.dev
List-Id: <mptcp.lists.linux.dev>
List-Post: <mailto:mptcp@lists.linux.dev>
List-Help: <mailto:mptcp+help@lists.linux.dev>
List-Subscribe: <mailto:mptcp+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:mptcp+unsubscribe@lists.linux.dev>
List-Owner: <mailto:mptcp+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261217-mptcp-reset-mpj-early-v4-6-a171e6dc2bfc@kernel.org>
References: <20261217-mptcp-reset-mpj-early-v4-0-a171e6dc2bfc@kernel.org>
In-Reply-To: <20261217-mptcp-reset-mpj-early-v4-0-a171e6dc2bfc@kernel.org>
To: MPTCP Linux <mptcp@lists.linux.dev>
Cc: Chenguang Zhao <chenguang.zhao@linux.dev>, 
 Gang Yan <gang.yan@linux.dev>, 
 "Matthieu Baerts (NGI0)" <matttbe@kernel.org>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=2017; i=matttbe@kernel.org;
 h=from:subject:message-id; bh=neWwBuHv4RMcJbjqCedm/rQ7nIgBRSG7HDMw53cTr1M=;
 b=owGbwMvMwCVWo/Th0Gd3rumMp9WSGLKVD237/jF0uSPz9A8ruwy5fO0O3Pz/5LjDnH3nwzaES
 20rEpn0tqOUhUGMi0FWTJFFui0yf+bzKt4SLz8LmDmsTCBDGLg4BWAim5cxMtx7rmC7svvmmu+7
 kliUA3SN1p1jlblcutMv1uWRsFhwtAkjwyxPK731/5+5qZzNMznwsXXpsYDroX/dE78wV9lMuFB
 QzAMA
X-Developer-Key: i=matttbe@kernel.org; a=openpgp;
 fpr=E8CB85F76877057A6E27F77AF6B7824F4269A073

It is strange to see them in the kernel code, plus it is more logical
that way: only do in-kernel PM specific for this PM.

Signed-off-by: Matthieu Baerts (NGI0) <matttbe@kernel.org>
---
v2: new
---
 net/mptcp/pm_kernel.c | 10 +++++-----
 1 file changed, 5 insertions(+), 5 deletions(-)

diff --git a/net/mptcp/pm_kernel.c b/net/mptcp/pm_kernel.c
index 9002109f8235..0c88ef566884 100644
--- a/net/mptcp/pm_kernel.c
+++ b/net/mptcp/pm_kernel.c
@@ -982,7 +982,7 @@ static int mptcp_nl_add_subflow_or_signal_addr(struct net *net,
 		struct mptcp_addr_info mpc_addr;
 
 		if (!READ_ONCE(msk->fully_established) ||
-		    mptcp_pm_is_userspace(msk))
+		    !mptcp_pm_is_kernel(msk))
 			goto next;
 
 		/* if the endp linked to the init sf is re-added with a != ID */
@@ -1108,7 +1108,7 @@ static int mptcp_nl_remove_subflow_and_signal_addr(struct net *net,
 		bool remove_subflow;
 
 		if (!READ_ONCE(msk->fully_established) ||
-		    mptcp_pm_is_userspace(msk))
+		    !mptcp_pm_is_kernel(msk))
 			goto next;
 
 		lock_sock(sk);
@@ -1156,7 +1156,7 @@ static int mptcp_nl_remove_id_zero_address(struct net *net,
 
 		if (list_empty(&msk->conn_list) ||
 		    !READ_ONCE(msk->fully_established) ||
-		    mptcp_pm_is_userspace(msk))
+		    !mptcp_pm_is_kernel(msk))
 			goto next;
 
 		mptcp_local_address((struct sock_common *)msk, &msk_local);
@@ -1304,7 +1304,7 @@ static void mptcp_nl_flush_addrs_list(struct net *net,
 		struct sock *sk = (struct sock *)msk;
 
 		if (READ_ONCE(msk->fully_established) &&
-		    !mptcp_pm_is_userspace(msk)) {
+		    mptcp_pm_is_kernel(msk)) {
 			lock_sock(sk);
 			mptcp_pm_flush_addrs_and_subflows(msk, rm_list, NULL);
 			release_sock(sk);
@@ -1520,7 +1520,7 @@ static void mptcp_pm_nl_set_flags_all(struct net *net,
 
 		if (list_empty(&msk->conn_list) ||
 		    !READ_ONCE(msk->fully_established) ||
-		    mptcp_pm_is_userspace(msk))
+		    !mptcp_pm_is_kernel(msk))
 			goto next;
 
 		lock_sock(sk);

-- 
2.55.0

