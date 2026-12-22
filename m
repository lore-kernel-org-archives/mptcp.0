Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797943352;
	b=nTblz+GY8RRC6BL9VBqoCKLFLwkU3LrkQ2Wf9ht9Nnv//g//7W21z8om43WGjVAfv5B5
	 JNazB0m+5hYp3LlKnSeD0Ku/y4SJ0AngtnXeKK9B9UtHGamgPaaWHvArUqkcKN2AhMzfm
	 E4rnbqiNMiPBLngkQ5AWsrRJKo4/GurJhIl5eDOQyyFzc6G84IbSvtCaqDwa9l5lydluz
	 38/lfSifJsZV4/zoOuMQHT7w/AITxDcP2gljrFxgCHazlDv8ZFqmPWIDdJsd4VdsqyS3W
	 Kcyg3x/qIXlFw8OavckNFlEtUr80hdoMYQ8C7bohDTQYsyvFwY/UkzTQfGuuyLRnwAg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797943352;
	h=Received:DKIM-Signature:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=lgDSuNgIPGleHAQAvWGnEAxiit0ZB9rNDAdoI4OSHMM=;
	b=sRk+lwGpRNhTYk1uaftnMi8eTWalC9wNmGTNB0Hch0wOx6iBSdmYi0fj0QaUZfmU03Zi
	 o1kxgmTcF94okeyHDbGTp6REmH6O9hgx5AQYq5gKvTkdrA0gkTQWYMYMpuwDbh8CXkCSc
	 3gb/dv3KpOdLraUgqm1KlhknQZv6oeqbxw+bk6Sqnr56HKym3cTN4yFjS+bZq4ANIFoKC
	 0B4b++d7O6cNabbgYgkgwgvvTkIngm01oKOTT3tie0laU0bwg+p1iCp4bF6N+9Fb7aLvD
	 FJ88LpBFkc4w5Fn9L3MbcQhoMHRBO15xwZeU6buZ4ERTDWsy6pECbcFDVRN8/wm/CvQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Y7WSgy5w;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9A5B0606A31A
	for <mptcp@lists.linux.dev>; Tue, 22 Dec 2026 12:42:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Y7WSgy5w
Received: by smtp.kernel.org (Postfix) with ESMTPSA id AB1631F000E7;
	Tue, 22 Dec 2026 12:42:31 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797943352;
	bh=lgDSuNgIPGleHAQAvWGnEAxiit0ZB9rNDAdoI4OSHMM=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc;
	b=Y7WSgy5wjm2pxpXHt25t8vEorsnkryRBHYX1cMwL0h/fbWKhTn9CiZv3z8tfOPVY5
	 mUhhOvzl6r9W6OQbaN0nNGYfdL6Qwz7KWFIgNJmg4FdWV9G0grCXDTnv1e81cpZiS+
	 xGVA1ge1Ke4a2UhsGT2QTtEqW2ec3n+y6ghzuRjLqqS5SPN3jlrZ8mUv/ct3Y9C4et
	 sv4v/l5Lu/hQI2ytyzX0/OPSBMu+zOTI216YvjqfoO/DjI5gyOTh7NSwXK0Vqm/P4y
	 2ZALCPsqNHhkQsjJu1h/zlROVAo+I2uc+ay1NXY+mWT59VM/Bwpo86ZvBNsmwGzg9D
	 +SvxN9KNYUCXw==
From: "Matthieu Baerts (NGI0)" <matttbe@kernel.org>
Date: Tue, 22 Dec 2026 13:41:39 +0100
Subject: [PATCH mptcp-net 12/13] mptcp: pm: tolerate extra_subflows reset
 on disconnect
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
Message-Id: <20261222-mptcp-cmason-fixes-extract1-v1-12-1869f51c504b@kernel.org>
References: <20261222-mptcp-cmason-fixes-extract1-v1-0-1869f51c504b@kernel.org>
In-Reply-To: <20261222-mptcp-cmason-fixes-extract1-v1-0-1869f51c504b@kernel.org>
To: MPTCP Linux <mptcp@lists.linux.dev>
Cc: "Matthieu Baerts (NGI0)" <matttbe@kernel.org>, 
 Tao Cui <cuitao@kylinos.cn>
X-Mailer: b4 0.17-dev
X-Developer-Signature: v=1; a=openpgp-sha256; l=3822; i=matttbe@kernel.org;
 h=from:subject:message-id; bh=U711obql/1flqxcwkIDFc65SYLFV+YUG7s6yx684xpw=;
 b=owGbwMvMwCVWo/Th0Gd3rumMp9WSGLK1CjSVMz6E7b10aMLDZhmm7t8H00tFNy+1irfxz+L96
 PD88evNHaUsDGJcDLJiiizSbZH5M59X8ZZ4+VnAzGFlAhnCwMUpABPh+c/I8Gyn1u9Zp1VU1rnf
 +hxwfydvhoHtBMFll/tqmMMr9gutNmNkOCN1/nvlyr/nX4VUZtTwzBSarftNrjl2GT/3Aqs900+
 /ZgAA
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

Do not warn in this case, when the msk is already in TCP_CLOSE: the
state is set before the counters are cleared. Still decrement a counter
that is not at 0, as such a subflow can also be accounted after the
reset. Keep a clamp and a rate-limited pr_warn() on the decrement sites
instead, to leave a trace of any imbalance we would still not know
about. This message can still be printed if the socket is reconnected in
the meantime, but the counter stays correct.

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
Since v4: new, Tao's patch from
    https://patch.msgid.link/20260904051150.1196427-3-cui.tao@linux.dev
    only skipping the warning in TCP_CLOSE, not the decrement, not to
    leak the count of a subflow accounted after the reset. The race with
    the join list is prevented by "mptcp: close the subflows from the
    join list": commit message and comment adapted to the remaining
    races. New title.
---
 net/mptcp/pm.c       |  5 ++++-
 net/mptcp/protocol.h | 10 ++++++++--
 2 files changed, 12 insertions(+), 3 deletions(-)

diff --git a/net/mptcp/pm.c b/net/mptcp/pm.c
index 3579c76909c8..4c7adabdbfee 100644
--- a/net/mptcp/pm.c
+++ b/net/mptcp/pm.c
@@ -672,8 +672,11 @@ void mptcp_pm_subflow_check_next(struct mptcp_sock *msk,
 	if (mptcp_pm_is_userspace(msk)) {
 		if (update_subflows) {
 			spin_lock_bh(&pm->lock);
-			if (!WARN_ON_ONCE(pm->extra_subflows == 0))
+			if (likely(pm->extra_subflows))
 				pm->extra_subflows--;
+			else
+				pr_warn_ratelimited("extra_subflows underflow, msk=%p\n",
+						    msk);
 			spin_unlock_bh(&pm->lock);
 		}
 		return;
diff --git a/net/mptcp/protocol.h b/net/mptcp/protocol.h
index 0c41ebb0e402..0efc19b52da4 100644
--- a/net/mptcp/protocol.h
+++ b/net/mptcp/protocol.h
@@ -1292,8 +1292,14 @@ u8 mptcp_pm_get_limit_extra_subflows(const struct mptcp_sock *msk);
 /* called under PM lock */
 static inline void __mptcp_pm_close_subflow(struct mptcp_sock *msk)
 {
-	if (!WARN_ON_ONCE(msk->pm.extra_subflows == 0) &&
-	    --msk->pm.extra_subflows < mptcp_pm_get_limit_extra_subflows(msk))
+	if (unlikely(msk->pm.extra_subflows == 0)) {
+		/* the counters might have been reset by a disconnect */
+		if (inet_sk_state_load((struct sock *)msk) != TCP_CLOSE)
+			pr_warn_ratelimited("extra_subflows underflow, msk=%p\n",
+					    msk);
+		return;
+	}
+	if (--msk->pm.extra_subflows < mptcp_pm_get_limit_extra_subflows(msk))
 		WRITE_ONCE(msk->pm.accept_subflow, true);
 }
 

-- 
2.55.0

