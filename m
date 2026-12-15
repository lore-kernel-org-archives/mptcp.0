Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797358093;
	b=RhI2uC90FEt6JK57I2ZDsRIA0tkmeoutKLtntYda4vcK1g5tDDIGws/ReI6hncm6qs9k
	 UG955TLDAn4bxl7NsbRCoX3bFsUEx6vOGks7Qwk1DKVHfonaCMeeYMD8RV/cIk/HZH7u0
	 sEi4lS2M43Xzi9xFi2QhxzbHzx0+XrvABS2IpbYPsPlNzd8vZlI0AQsV7bYEM+4uLm5il
	 obcMO/YPzBPp1dECe3izqMBvRTFthxLg5RHV7lnIAPx+AycRnjxQw8tJMXW+oNyB/Vrlp
	 c/9fOHUGPNuW8ivINa+Vwng+2i24ImcgWoDczxTNIvYrbTD35g5WXe/2bpKMmckFEPw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797358093;
	h=Received:DKIM-Signature:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=0oH6YWCWDIHLHyE+NE9SiKok3fXtlVv7JeHE8830XU0=;
	b=j99fq5O53/lvjGVsBl+oI3bLsNCuJF7X1uZaBFy4bawTbnSkXouXmLp2vqH7EITjWdTz
	 MklOXPyMdEfjjheasVgKONgpVwxNv/zcl3KqAhdKeLoNaV7wuZGFnkbvVrlaRzrCTVQ1q
	 UphJZhvVW7tg3VHh7Jx01YIGxKHUlEf9a9I4XWlP6QSrw39adE7vaO8kli58FzPGn+3MO
	 LGFa0/lp3VvqJlGLJlWEWDBYZQOH8IrTVyMgxGsc92652nioTRIgtIz6e3+JvyjOZiDYL
	 nwCZqJEBWq6s8ZobHA7qbQmQc6R1o8hsNR2dOjWCcKKyDbka0JJfssPa39Ln2inqBeQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=cRAIF8Uw;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EF081606A31D
	for <mptcp@lists.linux.dev>; Tue, 15 Dec 2026 18:08:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=cRAIF8Uw
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 1BB471F00936;
	Tue, 15 Dec 2026 18:08:11 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797358092;
	bh=0oH6YWCWDIHLHyE+NE9SiKok3fXtlVv7JeHE8830XU0=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc;
	b=cRAIF8UwA0E2tZcptkh5asDMA1tgypThXCmA+9uYXcHrRqZdxT+H/7nvMfRZFQbK7
	 LbBV9B6hju7gzl2HDiUufi28gK90husp7uXnh8wtkpnP/7d3j++QudG9+VhyhEpwWn
	 Yetk/GaSNi6dyEisIFYjFrLjAV7US/Xm4CI9i08hj7rmBMenwNoOLsIprPMIJ80QlI
	 mRfbW3kEWAx6aX7bNYMv8Wem0H/MZaGvnlO4TqJXV8iiItfDn4Rkxw4K3kw1Dp11hC
	 +kBLLN5ezIvoei30suS1+N2ebluPLP1fY+ggGi4knzrw3B+9L3yQa2PhmmJ1bylg4U
	 dj5Bc5v9WMCww==
From: "Matthieu Baerts (NGI0)" <matttbe@kernel.org>
Date: Tue, 15 Dec 2026 19:08:00 +0100
Subject: [PATCH mptcp-next v3 4/5] mptcp: pm: kernel: skip not fully
 established msk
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
Message-Id: <20261215-mptcp-reset-mpj-early-v3-4-51bcb67cec7f@kernel.org>
References: <20261215-mptcp-reset-mpj-early-v3-0-51bcb67cec7f@kernel.org>
In-Reply-To: <20261215-mptcp-reset-mpj-early-v3-0-51bcb67cec7f@kernel.org>
To: MPTCP Linux <mptcp@lists.linux.dev>
Cc: Chenguang Zhao <chenguang.zhao@linux.dev>, 
 Gang Yan <gang.yan@linux.dev>, 
 "Matthieu Baerts (NGI0)" <matttbe@kernel.org>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=2869; i=matttbe@kernel.org;
 h=from:subject:message-id; bh=0zZIIDGwZYS6vRz8+VRGPotBFP0IW9RV7xdc/TgRRxg=;
 b=owGbwMvMwCVWo/Th0Gd3rumMp9WSGLIVm9geSISrnbW4xX3APGPW9IqFbScmvHDYwRNbN++Pc
 s+GT03pHaUsDGJcDLJiiizSbZH5M59X8ZZ4+VnAzGFlAhnCwMUpABMJmsTI8NK7T6ehf7FkqObh
 97JT+jbHixn/ep1R9EXV9EbZHqOYnYwM+3e1BZ66oM5gGOnydq2Iz52eK6KLDjC4x2yNLuhN5Fj
 CDAA=
X-Developer-Key: i=matttbe@kernel.org; a=openpgp;
 fpr=E8CB85F76877057A6E27F77AF6B7824F4269A073

When iterating over each MPTCP connection after having removed MPTCP
endpoints, or changed their flags, there is no need to operate on
connections that are not fully established: not ready yet, or after a
fallback to TCP.

We can then safely skip those, as it was already done when adding new
endpoints.

Note that the connection state is not checked: it might still be
interesting to do some signalling while the connection is half closed.

Signed-off-by: Matthieu Baerts (NGI0) <matttbe@kernel.org>
---
v3:
 - Keep the fully_established check when adding endpoints: the
   mpc_endpoint_id still needs to be updated for half closed
   connections. (Clashiko)
 - Reword the title and the commit message accordingly. (Clashiko)
 - Note: as when adding endpoints, the changes done during the short
   window before a connection is fully established are not applied to
   it, even later on: rare, and only for this connection.
v2: don't check the connection state, except for new subflow/ADD_ADDR.
---
 net/mptcp/pm_kernel.c | 14 ++++++++++----
 1 file changed, 10 insertions(+), 4 deletions(-)

diff --git a/net/mptcp/pm_kernel.c b/net/mptcp/pm_kernel.c
index 47c6ccb0a29e..9002109f8235 100644
--- a/net/mptcp/pm_kernel.c
+++ b/net/mptcp/pm_kernel.c
@@ -1107,7 +1107,8 @@ static int mptcp_nl_remove_subflow_and_signal_addr(struct net *net,
 		struct sock *sk = (struct sock *)msk;
 		bool remove_subflow;
 
-		if (mptcp_pm_is_userspace(msk))
+		if (!READ_ONCE(msk->fully_established) ||
+		    mptcp_pm_is_userspace(msk))
 			goto next;
 
 		lock_sock(sk);
@@ -1153,7 +1154,9 @@ static int mptcp_nl_remove_id_zero_address(struct net *net,
 		struct mptcp_addr_info anno_addr;
 		bool announced;
 
-		if (list_empty(&msk->conn_list) || mptcp_pm_is_userspace(msk))
+		if (list_empty(&msk->conn_list) ||
+		    !READ_ONCE(msk->fully_established) ||
+		    mptcp_pm_is_userspace(msk))
 			goto next;
 
 		mptcp_local_address((struct sock_common *)msk, &msk_local);
@@ -1300,7 +1303,8 @@ static void mptcp_nl_flush_addrs_list(struct net *net,
 	while ((msk = mptcp_token_iter_next(net, &s_slot, &s_num)) != NULL) {
 		struct sock *sk = (struct sock *)msk;
 
-		if (!mptcp_pm_is_userspace(msk)) {
+		if (READ_ONCE(msk->fully_established) &&
+		    !mptcp_pm_is_userspace(msk)) {
 			lock_sock(sk);
 			mptcp_pm_flush_addrs_and_subflows(msk, rm_list, NULL);
 			release_sock(sk);
@@ -1514,7 +1518,9 @@ static void mptcp_pm_nl_set_flags_all(struct net *net,
 	while ((msk = mptcp_token_iter_next(net, &s_slot, &s_num)) != NULL) {
 		struct sock *sk = (struct sock *)msk;
 
-		if (list_empty(&msk->conn_list) || mptcp_pm_is_userspace(msk))
+		if (list_empty(&msk->conn_list) ||
+		    !READ_ONCE(msk->fully_established) ||
+		    mptcp_pm_is_userspace(msk))
 			goto next;
 
 		lock_sock(sk);

-- 
2.55.0

