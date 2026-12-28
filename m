Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798485998;
	b=AAJ+ext3AK1nGmSY3+Td4GK407foik5oqDUe4MaCSRcG5ea8UGAGTMrCTJ2THvWqlWrr
	 5P3DdMniGRFLBYoa4ASKNcY0+OaNsW/u70pQLNnM9EHjPrZ7VVXaj8L3wri8UKmyYuSWz
	 F+Mse+gitBv/RzfbLx8g1xY10RBo4AwONhBne0ZY2BtXTjxIT8dzd6UqFeQ2aH9Wysan/
	 VAZRzrHuVzx0pMU4ceAjq8uHgwTe+yNhc+IUQK52mZRyjOqH5+oGaJc0FJDLw0YRUuzYg
	 lgO06GLVUaaB/xrEnMvWXMdeda7mQfqtk7X+4Ow1Eqbvxz0bRulHMztthjc51amumgA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798485998;
	h=Received:DKIM-Signature:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=J2jqbU8v+5x10fttaWDV2upQz2HUbb6nrJbEFwwg1Vk=;
	b=w+6N4xJcJRsTMEy5PO3mjI+wF+FuHijoGDVVfIB4ErsGMv9CcLTvOPjODGYP7YkmmWDn
	 XNRAv15gZb1fcVS9Sw/lepdzUx/WxdeTCLiDHqsc/dQ1SaqsB7MjfrldfNMvQSc14F1zA
	 EW4Fky1A3JqPSrAaw4YLDcctm1SRHXMDNLNmGuDx+h5NEyzURmFHlW3W2NTc4vrBzvZC0
	 VLgGfKFem2b1exbnbxw3PLCgEDbCD98dB8xEZQ/YbM20lBP5Cb7SMIXQaEyZCRPvyAhcv
	 EEZ7C8v2QZDYx7TXbQg5bHWQRONdCvDG6LKzvHn7+UTH2vJdfo2HzSF377RyMKpTaqg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=mSs3sPM4;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A3D86606A31F
	for <mptcp@lists.linux.dev>; Mon, 28 Dec 2026 19:26:38 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=mSs3sPM4
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E8A991F000D9;
	Mon, 28 Dec 2026 19:26:37 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798485998;
	bh=J2jqbU8v+5x10fttaWDV2upQz2HUbb6nrJbEFwwg1Vk=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc;
	b=mSs3sPM46CaoIGf4uL/6weoMFtS6RKwmKpi5xOCkObsMdP7IrXQTV0wcA9rcwy+7A
	 pWYGZM/bFKaelpL4zOMX2+MH6T7ju7rw+kKg9+mtGV5xiDTZNGtl+Gk6QF13ra3LOa
	 IBNvN1b6grZ84qWksstKiGMEhTKViIFetDbkNylPjkx41R+wO1/a9Fzxol6oweOjka
	 qLLulSbFZ2TfH6L+T4IcKAN6b9+yKgE/WReRN47nogI59CzuJDpA+/XYtg0C+a8YJe
	 iojOaA1dojwnHJyFXD64pTop0fz64fuGykZIIlHp/ckQFGPw9zZXLyBTcL4VzS/L7R
	 HFbXUJI3MR3Xg==
From: "Matthieu Baerts (NGI0)" <matttbe@kernel.org>
Date: Mon, 28 Dec 2026 20:25:57 +0100
Subject: [PATCH mptcp-net v4 15/19] mptcp: pm: tolerate extra_subflows
 reset on disconnect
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
Message-Id: <20261228-mptcp-cmason-fixes-extract1-v4-15-de3bfa0879d9@kernel.org>
References: <20261228-mptcp-cmason-fixes-extract1-v4-0-de3bfa0879d9@kernel.org>
In-Reply-To: <20261228-mptcp-cmason-fixes-extract1-v4-0-de3bfa0879d9@kernel.org>
To: MPTCP Linux <mptcp@lists.linux.dev>
Cc: "Matthieu Baerts (NGI0)" <matttbe@kernel.org>, 
 Tao Cui <cuitao@kylinos.cn>
X-Mailer: b4 0.17-dev
X-Developer-Signature: v=1; a=openpgp-sha256; l=5431; i=matttbe@kernel.org;
 h=from:subject:message-id; bh=qsbFYPwOWm7BZom+/1msKt8T0/34kFM5TIjYCRnpBJs=;
 b=owGbwMvMwCVWo/Th0Gd3rumMp9WSGLKNtt+pPhv8aeLNRasfuPjU2BdMr6lx5bt5rTbukUN9t
 0POfUPljlIWBjEuBlkxRRbptsj8mc+reEu8/Cxg5rAygQxh4OIUgIkUHGRk2Mf89niF/7unohN7
 525kufOg6Gn11EdTuJwbInbw6S5W02Vk6H7EMEXU8DzjIdnChda+EUdv5rk6b1t/+bLUs//b7s/
 SZwEA
X-Developer-Key: i=matttbe@kernel.org; a=openpgp;
 fpr=E8CB85F76877057A6E27F77AF6B7824F4269A073

From: Tao Cui <cuitao@kylinos.cn>

The WARN_ON_ONCE() guards added to the extra_subflows decrement sites
turn out to be reachable:

mptcp_pm_data_reset() zeroes the counters when the MPTCP socket is
disconnected, while a subflow can be accounted just before, without the
msk socket lock: an MP_JOIN in mptcp_finish_join(), or a subflow created
via Netlink with the userspace PM. If the socket gets disconnected
(AF_UNSPEC) in between, this subflow is refused, and
mptcp_pm_close_subflow() then finds the counter already at 0, firing
the warning. On panic_on_warn kernels, this causes a panic, which is
worse than the silent wrap the guards replaced.

Via Netlink, take the msk socket lock before accounting the subflow: the
counter is then also correct if the socket is reconnected in between.

This lock cannot be taken for an MP_JOIN: do not warn when the msk is
already in TCP_CLOSE, the state is set before the counters are cleared.
Still decrement a counter that is not at 0, as such a subflow can also
be accounted after the reset. Keep a clamp and a rate-limited pr_warn()
instead, to leave a trace of any imbalance we would still not know
about, and use the same helper with the userspace PM.

This issue has been reported by Clashiko, while reviewing the patch
adding the guards. The race has been reproduced with a debug patch
delaying a subflow creation via Netlink after its accounting, while the
MPTCP socket was being disconnected:

  WARNING: net/mptcp/protocol.h:1295 at __mptcp_subflow_connect+0x471/0x560, CPU#3: pm_nl_ctl/159

Fixes: e99c1ca89071 ("mptcp: pm: add WARN_ON_ONCE guards on extra_subflows underflow")
Link: https://github.com/multipath-tcp/mptcp_net-next/issues/629
Suggested-by: Matthieu Baerts <matttbe@kernel.org>
Signed-off-by: Tao Cui <cuitao@kylinos.cn>
Co-developed-by: Matthieu Baerts (NGI0) <matttbe@kernel.org>
Signed-off-by: Matthieu Baerts (NGI0) <matttbe@kernel.org>
---
Changes in v4: use mptcp_pm_close_subflow() with the userspace PM as
    well, instead of the same code there. (Sashiko)
Changes in v2: take the msk lock before the accounting via Netlink, to
    have the right counter after a reconnection. (Clashiko, Sashiko)
Since v4: new, Tao's patch from
    https://patch.msgid.link/20260904051150.1196427-3-cui.tao@linux.dev
    only skipping the warning in TCP_CLOSE, not the decrement, not to
    leak the count of a subflow accounted after the reset. The race with
    the join list is prevented by "mptcp: close the subflows from the
    join list": commit message and comment adapted to the remaining
    races. New title.

Note (Clashiko): the reset of the counters without the PM lock is not
new, and handled by a patch for mptcp-next: "mptcp: pm: take pm->lock in
mptcp_pm_data_reset()".

Note (Sashiko): the counter can still be wrong by one after a disconnect
and a reconnection, both done while an MP_JOIN is being accounted then
refused in softirq: theoretical, and without real impact.

Note (Clashiko): two other issues with the subflows created via Netlink
are not new, and fixed by patches 9 and 13 from this other series:
https://patch.msgid.link/20261224-mptcp-pm-userspace-id0-case-v9-0-b2d3d2611e5b@kernel.org
---
 net/mptcp/pm.c           |  8 ++------
 net/mptcp/pm_userspace.c |  3 ++-
 net/mptcp/protocol.h     | 10 ++++++++--
 3 files changed, 12 insertions(+), 9 deletions(-)

diff --git a/net/mptcp/pm.c b/net/mptcp/pm.c
index 765a8f579a1f..6507a0898ef2 100644
--- a/net/mptcp/pm.c
+++ b/net/mptcp/pm.c
@@ -664,12 +664,8 @@ void mptcp_pm_subflow_check_next(struct mptcp_sock *msk,
 
 	update_subflows = subflow->request_join || subflow->mp_join;
 	if (mptcp_pm_is_userspace(msk)) {
-		if (update_subflows) {
-			spin_lock_bh(&pm->lock);
-			if (!WARN_ON_ONCE(pm->extra_subflows == 0))
-				pm->extra_subflows--;
-			spin_unlock_bh(&pm->lock);
-		}
+		if (update_subflows)
+			mptcp_pm_close_subflow(msk);
 		return;
 	}
 
diff --git a/net/mptcp/pm_userspace.c b/net/mptcp/pm_userspace.c
index f723a134356f..597261238d67 100644
--- a/net/mptcp/pm_userspace.c
+++ b/net/mptcp/pm_userspace.c
@@ -426,11 +426,12 @@ int mptcp_pm_nl_subflow_create_doit(struct sk_buff *skb, struct genl_info *info)
 	local.flags = entry.flags;
 	local.ifindex = entry.ifindex;
 
+	lock_sock(sk);
+
 	spin_lock_bh(&msk->pm.lock);
 	msk->pm.extra_subflows++;
 	spin_unlock_bh(&msk->pm.lock);
 
-	lock_sock(sk);
 	err = __mptcp_subflow_connect(sk, &local, &addr_r);
 	release_sock(sk);
 
diff --git a/net/mptcp/protocol.h b/net/mptcp/protocol.h
index 289a9235533f..9b0abbc6ad4c 100644
--- a/net/mptcp/protocol.h
+++ b/net/mptcp/protocol.h
@@ -1295,8 +1295,14 @@ u8 mptcp_pm_get_limit_extra_subflows(const struct mptcp_sock *msk);
 /* called under PM lock */
 static inline void __mptcp_pm_close_subflow(struct mptcp_sock *msk)
 {
-	if (!WARN_ON_ONCE(msk->pm.extra_subflows == 0) &&
-	    --msk->pm.extra_subflows < mptcp_pm_get_limit_extra_subflows(msk) &&
+	if (unlikely(msk->pm.extra_subflows == 0)) {
+		/* the counters might have been reset by a disconnect */
+		if (inet_sk_state_load((struct sock *)msk) != TCP_CLOSE)
+			pr_warn_ratelimited("extra_subflows underflow, msk=%p\n",
+					    msk);
+		return;
+	}
+	if (--msk->pm.extra_subflows < mptcp_pm_get_limit_extra_subflows(msk) &&
 	    mptcp_pm_is_kernel(msk))
 		WRITE_ONCE(msk->pm.accept_subflow, true);
 }

-- 
2.55.0

