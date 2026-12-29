Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798546073;
	b=Sem35sG7NJHtLiufMIkajnKFk54eBOInC1N3NlWerYa8VNjmeGh+8vuFPZYYy45MRupk
	 zzaQVy8jfG5mcpkDJUsnXMsOC4EcU0+tm6bBoTBqSnnIA+sHz1mwrY1wajuQCBTvW+xVp
	 YPkSbe11kcMEUxiro8wgE/g0nvtgFxEsLeYfBpcE/3J82+H6TmKWJML3UtCXh/j3C5NtX
	 c/cPlw+dyfeD91u81nw15ZhKqJXCq2m1ltly8bQ/lE4gjI9L5ml0FBBz1gK/IC1VekvSt
	 1OLYGb7NaQRj+0ARHeToOPhoYvDvJzAxSBeEkuyTcprcjQf2rqrLkddKmAbabYGTmjQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798546073;
	h=Received:DKIM-Signature:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=7JKjm2rgnSDOt7F2MaXvjvGHVk9m4azrojp6eKDy5hI=;
	b=RkVPKqoH9F2I3pdNW/r0MIG5CsETTM0l9BsrJY5Igvyc4bb2u2gk34n2qfSc34c4MzMr
	 4zbQA+MgZ4km9jzgQC1uJLg8iWiMWFx5+Pm3Iwns59eItzbLmaRvh1Fm2fjSoUQkh5XK/
	 /Sz+p4uir4QRMPYtzk2VeKzVhclSyW3jljyLRHUO9lI8wgiugn+U8ezz71iuw3Bk3Djk2
	 3EcUbjWu65ScJ6egiocg+whJyhimTdvFZZNAhMCcSocK+bHI2556TDlUr5Z6ioiyPJcG8
	 Gsk6XotWLhuEBhTvsMLfqUAqhq2oNkus8bNA+6j+bmsbTQOlfTxNRndz1oea9KNSTLA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=j2dkWEjS;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4FE93606A330
	for <mptcp@lists.linux.dev>; Tue, 29 Dec 2026 12:07:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=j2dkWEjS
Received: by smtp.kernel.org (Postfix) with ESMTPSA id BB64D1F000DE;
	Tue, 29 Dec 2026 12:07:52 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798546073;
	bh=7JKjm2rgnSDOt7F2MaXvjvGHVk9m4azrojp6eKDy5hI=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc;
	b=j2dkWEjSftq8cQHIUCwrAitGZqSrhT+wtjhNlzUvPLvJq2apwcaxbIZJZVBvsOgy8
	 NvJ4RHDtPfNsVvZRg7V/onkBqZo+uz3oLZ99MnnU8N78nd/7IBrGYKQkYY+1YUuAQz
	 PUZoS4L/9O9gJZHLqLCXqSKKtvwZaTmH9ZKrpyDZn5Aj7Q68swVBp+0aSBmU76ggtN
	 waxx6xfmGua7nzQickoIsf8W8WVnffrKsvyyGSImkfZiDvA4P3D2CdtsnC2ROjLrlE
	 5Xs7WyluV+N/3H4O/OHmihmYDvtA5IymsS6B1xDKxOmGlOC6d5vD9+4iL6rqkiGNfa
	 ebGGTwoEc3pLQ==
From: "Matthieu Baerts (NGI0)" <matttbe@kernel.org>
Date: Tue, 29 Dec 2026 13:06:14 +0100
Subject: [PATCH mptcp-next mptcp-net v10 09/19] mptcp: pm: userspace: no
 cmd after a disconnect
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
Message-Id: <20261229-mptcp-pm-userspace-id0-case-v10-9-446ff86ebfbd@kernel.org>
References: <20261229-mptcp-pm-userspace-id0-case-v10-0-446ff86ebfbd@kernel.org>
In-Reply-To: <20261229-mptcp-pm-userspace-id0-case-v10-0-446ff86ebfbd@kernel.org>
To: MPTCP Linux <mptcp@lists.linux.dev>
Cc: "Matthieu Baerts (NGI0)" <matttbe@kernel.org>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=6653; i=matttbe@kernel.org;
 h=from:subject:message-id; bh=YpsyUfRMj8mhIUJlhBaLIBBBb0XGvYDk8PlWOHZ8N7o=;
 b=owGbwMvMwCVWo/Th0Gd3rumMp9WSGLKNF3VW9Szf66hb26qrfWZG9K2oXDFFvq6qGDYRaa7mH
 TzcjHIdpSwMYlwMsmKKLNJtkfkzn1fxlnj5WcDMYWUCGcLAxSkAE+H1ZfjvyeIbIfSeWS7w8YK9
 hy4XX9marOzMaOLquDrILYJjwsc4hr8Czj81fXfOOM1UzuA+6855ObvyT6I/laPeWoafYHiavps
 PAA==
X-Developer-Key: i=matttbe@kernel.org; a=openpgp;
 fpr=E8CB85F76877057A6E27F77AF6B7824F4269A073

When the userspace daemon sends a command, the connection can be
disconnected by its application before the msk lock is taken. If this
socket is then reused, the command was applied to the next connection,
even if it was not for this one, e.g. an address was announced to the
other peer, or the backup flag was changed. The worst case is when
removing the ID 0: an RM_ADDR was sent, and the other peer was closing
the initial subflow. Without other ones, the next connection cannot
continue.

Once the lock is held, check that this is still the same connection,
thanks to its token. This is done for all the commands, including the
ones only reading the list of addresses, not to get the ones from the
next connection. The lock then has to be taken before modifying this
list.

This race has been found by an AI code review agent (Clashiko). It has
been reproduced with each command, by adding a delay before taking the
lock, with an application calling connect(AF_UNSPEC), then connect()
again with the same socket.

Fixes: 9ab4807c84a4 ("mptcp: netlink: Add MPTCP_PM_CMD_ANNOUNCE")
Signed-off-by: Matthieu Baerts (NGI0) <matttbe@kernel.org>
---
Note: the token 0, used by disconnected sockets, is refused with
"mptcp: reject token 0 in mptcp_token_get_sock()", in another series.
v9: new, for a pre-existing issue found by Clashiko. For mptcp-next: not
    urgent.
v10: also when getting and dumping addresses. (Clashiko)
---
 net/mptcp/pm_userspace.c | 68 +++++++++++++++++++++++++++++++++++++++---------
 1 file changed, 56 insertions(+), 12 deletions(-)

diff --git a/net/mptcp/pm_userspace.c b/net/mptcp/pm_userspace.c
index 198d6bddf8ba..edc68371edf8 100644
--- a/net/mptcp/pm_userspace.c
+++ b/net/mptcp/pm_userspace.c
@@ -224,6 +224,22 @@ static struct mptcp_sock *mptcp_userspace_pm_get_sock(const struct genl_info *in
 	return msk;
 }
 
+/* Only if not disconnected in the meantime: not for the next connection */
+static bool mptcp_userspace_pm_lock_sock(struct mptcp_sock *msk,
+					 const struct genl_info *info)
+{
+	struct nlattr *token = info->attrs[MPTCP_PM_ATTR_TOKEN];
+	struct sock *sk = (struct sock *)msk;
+
+	lock_sock(sk);
+	if (nla_get_u32(token) == msk->token)
+		return true;
+
+	release_sock(sk);
+	NL_SET_ERR_MSG_ATTR(info->extack, token, "invalid token");
+	return false;
+}
+
 int mptcp_pm_nl_announce_doit(struct sk_buff *skb, struct genl_info *info)
 {
 	struct mptcp_pm_addr_entry addr_val;
@@ -261,14 +277,18 @@ int mptcp_pm_nl_announce_doit(struct sk_buff *skb, struct genl_info *info)
 		goto announce_err;
 	}
 
+	if (!mptcp_userspace_pm_lock_sock(msk, info)) {
+		err = -EINVAL;
+		goto announce_err;
+	}
+
 	err = mptcp_userspace_pm_append_new_local_addr(msk, &addr_val, false);
 	if (err < 0) {
 		NL_SET_ERR_MSG_ATTR(info->extack, addr,
 				    "did not match address and id");
-		goto announce_err;
+		goto release_sock;
 	}
 
-	lock_sock(sk);
 	spin_lock_bh(&msk->pm.lock);
 
 	if (mptcp_pm_announced_alloc(msk, &addr_val.addr)) {
@@ -278,9 +298,11 @@ int mptcp_pm_nl_announce_doit(struct sk_buff *skb, struct genl_info *info)
 	}
 
 	spin_unlock_bh(&msk->pm.lock);
-	release_sock(sk);
 
 	err = 0;
+release_sock:
+	release_sock(sk);
+
  announce_err:
 	sock_put(sk);
 	return err;
@@ -328,7 +350,10 @@ int mptcp_pm_nl_remove_doit(struct sk_buff *skb, struct genl_info *info)
 
 	sk = (struct sock *)msk;
 
-	lock_sock(sk);
+	if (!mptcp_userspace_pm_lock_sock(msk, info)) {
+		sock_put(sk);
+		return err;
+	}
 
 	spin_lock_bh(&msk->pm.lock);
 	match = mptcp_userspace_pm_lookup_addr_by_id(msk, id_val);
@@ -413,21 +438,23 @@ int mptcp_pm_nl_subflow_create_doit(struct sk_buff *skb, struct genl_info *info)
 	if (!entry.addr.id)
 		entry.addr.port = 0;
 
+	if (!mptcp_userspace_pm_lock_sock(msk, info)) {
+		err = -EINVAL;
+		goto create_err;
+	}
+
 	err = mptcp_userspace_pm_append_new_local_addr(msk, &entry, false);
 	if (err < 0) {
 		NL_SET_ERR_MSG_ATTR(info->extack, laddr,
 				    "did not match address and id");
-		goto create_err;
+		goto release_sock;
 	}
 
 	spin_lock_bh(&msk->pm.lock);
 	msk->pm.extra_subflows++;
 	spin_unlock_bh(&msk->pm.lock);
 
-	lock_sock(sk);
 	err = __mptcp_subflow_connect(sk, &local, &addr_r);
-	release_sock(sk);
-
 	if (err) {
 		GENL_SET_ERR_MSG_FMT(info, "connect error: %d", err);
 
@@ -436,6 +463,9 @@ int mptcp_pm_nl_subflow_create_doit(struct sk_buff *skb, struct genl_info *info)
 		spin_unlock_bh(&msk->pm.lock);
 	}
 
+release_sock:
+	release_sock(sk);
+
  create_err:
 	sock_put(sk);
 	return err;
@@ -544,7 +574,11 @@ int mptcp_pm_nl_subflow_destroy_doit(struct sk_buff *skb, struct genl_info *info
 		goto destroy_err;
 	}
 
-	lock_sock(sk);
+	if (!mptcp_userspace_pm_lock_sock(msk, info)) {
+		err = -EINVAL;
+		goto destroy_err;
+	}
+
 	ssk = mptcp_nl_find_ssk(msk, &addr_l.addr, &addr_r);
 	if (!ssk) {
 		GENL_SET_ERR_MSG(info, "subflow not found");
@@ -609,6 +643,11 @@ int mptcp_userspace_pm_set_flags(struct mptcp_pm_addr_entry *local,
 	if (local->flags & MPTCP_PM_ADDR_FLAG_BACKUP)
 		bkup = 1;
 
+	if (!mptcp_userspace_pm_lock_sock(msk, info)) {
+		ret = -EINVAL;
+		goto set_flags_err;
+	}
+
 	spin_lock_bh(&msk->pm.lock);
 	entry = mptcp_userspace_pm_lookup_addr(msk, &local->addr);
 	if (entry) {
@@ -619,7 +658,6 @@ int mptcp_userspace_pm_set_flags(struct mptcp_pm_addr_entry *local,
 	}
 	spin_unlock_bh(&msk->pm.lock);
 
-	lock_sock(sk);
 	ret = mptcp_pm_mp_prio_send_ack(msk, &local->addr, &rem, bkup);
 	release_sock(sk);
 
@@ -654,7 +692,9 @@ int mptcp_userspace_pm_dump_addr(struct sk_buff *msg,
 
 	sk = (struct sock *)msk;
 
-	lock_sock(sk);
+	if (!mptcp_userspace_pm_lock_sock(msk, info))
+		goto out;
+
 	spin_lock_bh(&msk->pm.lock);
 	mptcp_for_each_userspace_pm_addr(msk, entry) {
 		if (is_init_id0(entry) || test_bit(entry->addr.id, bitmap->map))
@@ -669,6 +709,7 @@ int mptcp_userspace_pm_dump_addr(struct sk_buff *msg,
 	release_sock(sk);
 	ret = msg->len;
 
+out:
 	sock_put(sk);
 	return ret;
 }
@@ -687,7 +728,9 @@ int mptcp_userspace_pm_get_addr(u8 id, struct mptcp_pm_addr_entry *addr,
 
 	sk = (struct sock *)msk;
 
-	lock_sock(sk);
+	if (!mptcp_userspace_pm_lock_sock(msk, info))
+		goto out;
+
 	spin_lock_bh(&msk->pm.lock);
 	entry = mptcp_userspace_pm_lookup_addr_by_id(msk, id);
 	if (entry) {
@@ -697,6 +740,7 @@ int mptcp_userspace_pm_get_addr(u8 id, struct mptcp_pm_addr_entry *addr,
 	spin_unlock_bh(&msk->pm.lock);
 	release_sock(sk);
 
+out:
 	sock_put(sk);
 	return ret;
 }

-- 
2.55.0

