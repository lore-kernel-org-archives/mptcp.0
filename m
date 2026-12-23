Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798023991;
	b=DiXB+Fpww46sN7MR3j9MU5pm3OLsZBLpkQBbtMKusAJZXBpbfBBx+0k6C3ipR7tsai5v
	 GTLl+M/HLC+UV7OYZqzFYvcK5kY/rZPMF7EYKBUl0bFDcmoBwEK3toEhMbQDYKuYP30Br
	 IH82137zsZnYlX/PJIxfwx7fwj9pqoybt6dmFvQoP37PWD5siyEwmo1TgoTjr5aG1/TRZ
	 Qyx4w92AAH7MwGva6MKpkVqhDk2ldPeK3wdc03uUwz5ON56V9WNzkoMjDhqEUWnTKvCtN
	 jd9So76MHnyZcvskmOF2vFqQvSpXSgm8h4UuLl7daOz/cf5fFYCtlUavnslyqTPU96g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798023991;
	h=Received:DKIM-Signature:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=T+pKUH3sshmBEsbvbg+cwpjy+aFwpVpAPhz3oQg2kjc=;
	b=dmWB6908uE8dZ6FUrbhEPMvkRPUJXB6VSBOSStYFE8Nk/Y3FNncoQ1ET64nmhBGQ3zVn
	 RERxnnKnUcK4i96G8uooeJ8c4DZhpMhdjozna7Wgi8yd+Z0YdYlx3KSjqpAovnGdnQ4rv
	 /pgvLSjC8usZQiBOjgIlFZFsUu6jr0vNSmCVY1TfWmpGaocKLZE6xa/2ybzAdXcw6KJ6l
	 fn9a8GJMq7Pp6BmBKc4sxn/JVvimOhN1M7CnunQCuH88wQnuOkfYNpJIymQQxp/UvemJs
	 ht5nLA2UH875+lOh6VxJEj4YmGWsmZBcRdEQpNgrIa8g2gEwhXM8IkytVroNZzQvgnw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=X9lgKNhj;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3F8F4606A31A
	for <mptcp@lists.linux.dev>; Wed, 23 Dec 2026 11:06:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=X9lgKNhj
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 5B7F21F000DA;
	Wed, 23 Dec 2026 11:06:30 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798023991;
	bh=T+pKUH3sshmBEsbvbg+cwpjy+aFwpVpAPhz3oQg2kjc=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc;
	b=X9lgKNhj+XibHDwcunyG2VUe+nX4qJHjD0hq+5Gk8eneM1Ce9xQkDsq1veMMzu90s
	 y06sQYunlrErGYkiF/pUdZSW6yvMTfeVuWv0be32FkR45YUvZYYzrnywWDiH/wpO7i
	 6dkAYz9RrmQCV4jaeToIpNP3jheLLT5Dx3LzZkx/C53GxtQ1sdSWNOLUcRdw4LNrF1
	 S7fbpPf8eeSrmJ6HxDA86J1jssRQ4GBFimMb1lV0QoZi7oliIdh5FST11MU5mtbqLk
	 mf9vmYZ5e5Y0Dg4An0x9dPS4rcVBr0IGha+1jGpDmNm+DJR9qjKqscVfrQJBe1i35w
	 74TaxaTX1DAsQ==
From: "Matthieu Baerts (NGI0)" <matttbe@kernel.org>
Date: Wed, 23 Dec 2026 12:05:28 +0100
Subject: [PATCH mptcp-next v7 8/9] mptcp: pm: kernel: no RM_ADDR after a
 disconnect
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
Message-Id: <20261223-mptcp-reset-mpj-early-v7-8-b2675bf64324@kernel.org>
References: <20261223-mptcp-reset-mpj-early-v7-0-b2675bf64324@kernel.org>
In-Reply-To: <20261223-mptcp-reset-mpj-early-v7-0-b2675bf64324@kernel.org>
To: MPTCP Linux <mptcp@lists.linux.dev>
Cc: Chenguang Zhao <chenguang.zhao@linux.dev>, 
 Gang Yan <gang.yan@linux.dev>, 
 "Matthieu Baerts (NGI0)" <matttbe@kernel.org>
X-Mailer: b4 0.17-dev
X-Developer-Signature: v=1; a=openpgp-sha256; l=4404; i=matttbe@kernel.org;
 h=from:subject:message-id; bh=teAY81L6YMnxWeMNpguwHeTsa1DgFC4MmQ+SpM8bdqQ=;
 b=owGbwMvMwCVWo/Th0Gd3rumMp9WSGLK1V2uq356a72f0oC/3ZZWhlo+3ANum0wW/89s/+HaxT
 pCWK9nXUcrCIMbFICumyCLdFpk/83kVb4mXnwXMHFYmkCEMXJwCMBF1Y0aGi7EmYp9z+jbZxGvr
 HF0uYBi/KT7sa9IJHYFn18/HPn97iZHh/Z2kKj2RXdrbi+yvNm5KFeHNOi9z9v1rftbEi/vPtJ5
 gAQA=
X-Developer-Key: i=matttbe@kernel.org; a=openpgp;
 fpr=E8CB85F76877057A6E27F77AF6B7824F4269A073

When an endpoint is being removed, a connection can be disconnected by
its application while the in-kernel PM is waiting for the msk lock. An
RM_ADDR was then queued on a closed connection, to be sent with the next
one if the socket is reused. When it is for the ID 0, the peer closes
the initial subflow of this new connection, which cannot continue
without other subflows. The same can happen if the new connection is
already established when the lock is acquired, even if it is from
another address.

Once the lock is held, check again that the connection is still fully
established, and that it is the same one, thanks to its token. The other
loops are not modified: they don't queue any RM_ADDR on a closed
connection, and the impact on the next one is limited, e.g. the endpoint
linked to its initial subflow is not marked as used.

This race has been found by AI code review agents (Sashiko, Clashiko).
It has been reproduced by adding a delay before taking the lock: the
data sent on the next connection were not received by the peer. With
Packetdrill, the RM_ADDR was seen in the 3rd ACK of the next connection:

  script packet:  1.043428 . 1:1(0) ack 1 <mp_capable v1 flags: |H| sender_key: 13266890146510850771 receiver_key: 4>
  actual packet:  1.043356 . 1:1(0) ack 1 win 1050 <mp_capable v1 flags: |H| sender_key: 13266890146510850771 receiver_key: 4,remove_address address_id:[0]>

Note for the backports: without the previous commit ("mptcp: pm: kernel:
skip not fully established msk"), the connections not fully established
yet are then also skipped by these two loops, which is fine. In v6.12
and older, there are conflicts because of renamed helpers, and in v6.6
and older, this code is in pm_netlink.c: the token simply has to be read
at the beginning of the loops, and the new check added after
lock_sock().

Fixes: b29fcfb54cd7 ("mptcp: full disconnect implementation")
Signed-off-by: Matthieu Baerts (NGI0) <matttbe@kernel.org>
---
v7: also skip the next connection if it is already established, by
    checking the token. (Clashiko)
v6: new, for an issue spotted by Sashiko, while reviewing the previous
    patch.
---
 net/mptcp/pm_kernel.c | 12 ++++++++++++
 1 file changed, 12 insertions(+)

diff --git a/net/mptcp/pm_kernel.c b/net/mptcp/pm_kernel.c
index 3c8659043415..29dc256cf118 100644
--- a/net/mptcp/pm_kernel.c
+++ b/net/mptcp/pm_kernel.c
@@ -1137,6 +1137,7 @@ static int mptcp_nl_remove_subflow_and_signal_addr(struct net *net,
 
 	while ((msk = mptcp_token_iter_next(net, &s_slot, &s_num)) != NULL) {
 		struct sock *sk = (struct sock *)msk;
+		u32 token = READ_ONCE(msk->token);
 		bool remove_subflow;
 
 		if (!READ_ONCE(msk->fully_established) ||
@@ -1144,6 +1145,10 @@ static int mptcp_nl_remove_subflow_and_signal_addr(struct net *net,
 			goto next;
 
 		lock_sock(sk);
+		/* disconnected in the meantime: not for the next connection */
+		if (!READ_ONCE(msk->fully_established) || token != msk->token)
+			goto unlock;
+
 		remove_subflow = mptcp_pm_has_subflow_saddr(msk, addr);
 		mptcp_pm_remove_announced(msk, addr, remove_subflow &&
 					  !(entry->flags & MPTCP_PM_ADDR_FLAG_IMPLICIT));
@@ -1161,6 +1166,7 @@ static int mptcp_nl_remove_subflow_and_signal_addr(struct net *net,
 
 		if (msk->mpc_endpoint_id == entry->addr.id)
 			msk->mpc_endpoint_id = 0;
+unlock:
 		release_sock(sk);
 
 next:
@@ -1182,6 +1188,7 @@ static int mptcp_nl_remove_id_zero_address(struct net *net,
 
 	while ((msk = mptcp_token_iter_next(net, &s_slot, &s_num)) != NULL) {
 		struct sock *sk = (struct sock *)msk;
+		u32 token = READ_ONCE(msk->token);
 		struct mptcp_addr_info msk_local;
 		struct mptcp_addr_info anno_addr;
 		bool announced;
@@ -1196,6 +1203,10 @@ static int mptcp_nl_remove_id_zero_address(struct net *net,
 			goto next;
 
 		lock_sock(sk);
+		/* disconnected in the meantime: not for the next connection */
+		if (!READ_ONCE(msk->fully_established) || token != msk->token)
+			goto unlock;
+
 		/* Drop a possibly pending ADD_ADDR for this address. */
 		anno_addr = msk_local;
 		anno_addr.port = 0;
@@ -1207,6 +1218,7 @@ static int mptcp_nl_remove_id_zero_address(struct net *net,
 		mptcp_pm_rm_subflow(msk, &list);
 		__mark_subflow_endp_available(msk, 0);
 		spin_unlock_bh(&msk->pm.lock);
+unlock:
 		release_sock(sk);
 
 next:

-- 
2.55.0

