Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798655759;
	b=su2WLN/7xklVNgXjKVd8cFeBiDCtSeW09MTZQHKavfrqEx9J/HdLiBEZDDeYu5MlJ05U
	 3vux7Awgowrz8k2FvR9Kdqs1zKGo4OSwleh4b3ZUR0w2CXB8vQx7qxor7VYSDfLhdAa+6
	 HGxqQ491UIx5PNmepMs9Epcer5+fpx4zZd7md6F7wJlul9UucKuYjIeqqHiWVKfb2hHj4
	 rxjwKKmRsPHMQpUhPsT5E0XDeDHP8FAVzWBN9qLxn7VGnQ/JJmoDwy45Bbvr6jwUjVJWb
	 PeygcUWBTNwHiKpwwdT6UWUYZFcXg3Iy92aUyMD2DDlpD2k0talu65BEll1gz12GT8w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798655759;
	h=Received:DKIM-Signature:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=YgssH7lXlYWsC931iJRzt4y98mGG/cIbZVo07NJJIPE=;
	b=hrJ3h6c5tpj4zhV4FAU+KGCvEvUnRfOafGpnt0PI1yfNzwE3fMf0H4xMjG1R33SW/xkm
	 DtlFqHZ1mrKlktv8MMba6yFqmmwO+YhCCOW4fcnNcm0r4+19Lf+SxEkT959iFusgS3J/1
	 GseP13VlB1Qag3k45tMQZ6WqI7meM041XdIeWmQYDVZgsQ4CuKQRN65wFziD9sPMRDEJ9
	 LAAAsmQAh7YCZWmOLY0dFGJfsLsNnrG7VdBpejOOKi3Tbp0PAGz0GC2D3vRpMNMKNt/tp
	 10aY2DWdBwNvxdUuLWy3CBnuERukMTKwNZa0V96JCymTs/Mewq4qAQq8FcfzC/vFAaQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=BB1tiakw;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6402D606A31F
	for <mptcp@lists.linux.dev>; Wed, 30 Dec 2026 18:35:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=BB1tiakw
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 480241F000C2;
	Wed, 30 Dec 2026 18:35:58 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798655759;
	bh=YgssH7lXlYWsC931iJRzt4y98mGG/cIbZVo07NJJIPE=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc;
	b=BB1tiakwE05dawT9q/20a43QfOas6+ehFRxBvMGcgReWnnIc2/MKQZQScOCbFInDT
	 sq8H65pAj7HYO2sHR15yVEo8ENj3ZCW32hsQ4c9TxkMbe36m7wmg13HyL5sn6Fz9ej
	 jKnrUlWrjR/VS7vIIMjQacxPALAOdxhd174x586e4CUMvmeYe7n0kaJn/41ufS8ZEJ
	 qB8WQpT8M3p4rnAt/G7wdIJFNgFALRwMBLZhxCd6UZFXb62oXuv8TJN/p0RhYIWhwz
	 3vpF0hjkLRft5ZD8fxH+LuHn4/iAOidGY1GjEg4DEcPlhyzr5J6lkX3lhcQ8SVa0oq
	 VqRlYN/3VuXZA==
From: "Matthieu Baerts (NGI0)" <matttbe@kernel.org>
Date: Wed, 30 Dec 2026 19:35:31 +0100
Subject: [PATCH mptcp-net mptcp-next v9 02/13] mptcp: pm: kernel: C-flag:
 use announced endp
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
Message-Id: <20261230-mptcp-reset-mpj-early-v9-2-1d4dd1835388@kernel.org>
References: <20261230-mptcp-reset-mpj-early-v9-0-1d4dd1835388@kernel.org>
In-Reply-To: <20261230-mptcp-reset-mpj-early-v9-0-1d4dd1835388@kernel.org>
To: MPTCP Linux <mptcp@lists.linux.dev>
Cc: Chenguang Zhao <chenguang.zhao@linux.dev>, 
 Gang Yan <gang.yan@linux.dev>, 
 "Matthieu Baerts (NGI0)" <matttbe@kernel.org>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=4810; i=matttbe@kernel.org;
 h=from:subject:message-id; bh=kDroFNjSM5QsRX+4wtdOi50ztCwMOUmILqcVALNz0VE=;
 b=owGbwMvMwCVWo/Th0Gd3rumMp9WSGLJN/ZnXcqjO/hu9SzjfZb+q7sqMqQfXqf2/nWetKlM1c
 aXsJO/ejlIWBjEuBlkxRRbptsj8mc+reEu8/Cxg5rAygQxh4OIUgInkmDD8L/n5IONxUTdvmZDi
 x3WHvj1dpVpl3/NB4s2RBQ1ZIXuf6jD8L5AMaTRXWld1VVTi13uOcK1yb4GkFy77Mw/0rfPMC0p
 nBAA=
X-Developer-Key: i=matttbe@kernel.org; a=openpgp;
 fpr=E8CB85F76877057A6E27F77AF6B7824F4269A073

When the other peer does not accept joins to its initial address and
port (C-flag), and with the default limits -- accepting no ADD_ADDR --
the first ADD_ADDR is accepted, to use the 'subflow' endpoints with it.

This special case was only possible when no 'subflow' endpoints were
marked as used. But if one of them is also a 'signal' endpoint, it is
marked as used when it is announced, at the beginning of the connection.
An ADD_ADDR received after that was then only echoed: no additional
subflows were created, not even from the other 'subflow' endpoints.

Also support this special case when no ADD_ADDR has been accepted yet,
and then look at all the 'subflow' endpoints, including the ones that
have already been announced.

This issue has been found by an AI code review agent (Clashiko). It has
been reproduced by adding the 'signal' endpoint on the server side once
the connection was established, with one 'signal subflow' endpoint on
the client side: no MP_JOIN was sent.

Note for the backports: in v6.12 and older, there is a conflict, because
the two modified loops are in fill_local_addresses_vec(), and the
endpoint of the initial subflow is found by comparing the addresses,
without mpc_endpoint_id. v5.15 is not affected: an announced endpoint is
not marked as used there.

Fixes: 4b1ff850e0c1 ("mptcp: pm: in-kernel: usable client side with C-flag")
Signed-off-by: Matthieu Baerts (NGI0) <matttbe@kernel.org>
---
v9: new, for a pre-existing issue found by Clashiko, while reviewing the
    previous patch. For -net.
---
 net/mptcp/pm_kernel.c | 47 +++++++++++++++++++++++++----------------------
 net/mptcp/protocol.h  |  3 ++-
 2 files changed, 27 insertions(+), 23 deletions(-)

diff --git a/net/mptcp/pm_kernel.c b/net/mptcp/pm_kernel.c
index 8cb5c7771ece..76f07a510dc7 100644
--- a/net/mptcp/pm_kernel.c
+++ b/net/mptcp/pm_kernel.c
@@ -502,12 +502,10 @@ fill_local_addresses_vec_fullmesh(struct mptcp_sock *msk,
 		is_id0 = local->addr.id == msk->mpc_endpoint_id;
 
 		if (c_flag_case &&
-		    (entry->flags & MPTCP_PM_ADDR_FLAG_SUBFLOW)) {
-			__clear_bit(local->addr.id, msk->pm.id_avail_bitmap);
-
-			if (!is_id0)
-				msk->pm.local_addr_used++;
-		}
+		    (entry->flags & MPTCP_PM_ADDR_FLAG_SUBFLOW) &&
+		    __test_and_clear_bit(local->addr.id,
+					 msk->pm.id_avail_bitmap) && !is_id0)
+			msk->pm.local_addr_used++;
 
 		/* Special case for ID0: set the correct ID */
 		if (is_id0)
@@ -595,27 +593,31 @@ fill_local_addresses_vec_c_flag(struct mptcp_sock *msk,
 {
 	u8 limit_extra_subflows = mptcp_pm_get_limit_extra_subflows(msk);
 	struct pm_nl_pernet *pernet = pm_nl_get_pernet_from_msk(msk);
-	u8 endp_subflow_max = mptcp_pm_get_endp_subflow_max(msk);
 	struct sock *sk = (struct sock *)msk;
+	struct mptcp_pm_addr_entry *entry;
 	struct mptcp_pm_local *local;
 	int i = 0;
 
-	while (msk->pm.local_addr_used < endp_subflow_max) {
+	rcu_read_lock();
+	list_for_each_entry_rcu(entry, &pernet->endp_list, list) {
+		bool is_id0 = entry->addr.id == msk->mpc_endpoint_id;
+
+		if (!(entry->flags & MPTCP_PM_ADDR_FLAG_SUBFLOW))
+			continue;
+
+		/* Already marked as used if announced: also a 'signal' endp */
+		if (__test_and_clear_bit(entry->addr.id,
+					 msk->pm.id_avail_bitmap) && !is_id0)
+			msk->pm.local_addr_used++;
+
+		if (is_id0 ||
+		    !mptcp_pm_addr_families_match(sk, &entry->addr, remote))
+			continue;
+
 		local = &locals[i];
-
-		if (!select_local_address(pernet, msk, local))
-			break;
-
-		__clear_bit(local->addr.id, msk->pm.id_avail_bitmap);
-
-		if (local->addr.id == msk->mpc_endpoint_id)
-			continue;
-
-		/* Increment before checking families, similar to non C-flag */
-		msk->pm.local_addr_used++;
-
-		if (!mptcp_pm_addr_families_match(sk, &local->addr, remote))
-			continue;
+		local->addr = entry->addr;
+		local->flags = entry->flags;
+		local->ifindex = entry->ifindex;
 
 		msk->pm.extra_subflows++;
 		i++;
@@ -624,6 +626,7 @@ fill_local_addresses_vec_c_flag(struct mptcp_sock *msk,
 		    i == locals_size)
 			break;
 	}
+	rcu_read_unlock();
 
 	return i;
 }
diff --git a/net/mptcp/protocol.h b/net/mptcp/protocol.h
index 9b0abbc6ad4c..f6074729aa83 100644
--- a/net/mptcp/protocol.h
+++ b/net/mptcp/protocol.h
@@ -1317,7 +1317,8 @@ static inline void mptcp_pm_close_subflow(struct mptcp_sock *msk)
 static inline bool mptcp_pm_add_addr_c_flag_case(struct mptcp_sock *msk)
 {
 	return READ_ONCE(msk->pm.remote_deny_join_id0) &&
-	       msk->pm.local_addr_used == 0 &&
+	       (msk->pm.local_addr_used == 0 ||
+		msk->pm.add_addr_accepted == 0) &&
 	       mptcp_pm_get_limit_add_addr_accepted(msk) == 0 &&
 	       msk->pm.extra_subflows < mptcp_pm_get_limit_extra_subflows(msk);
 }

-- 
2.55.0

