Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798656605;
	b=owccRWM/U7U/OAyPYEJnlg/o0HxLQCJORY3jmdpPTgNpDGmL7qwwxxlDufH29XAk2J5G
	 C95NhbiTbg7CpPhBToKckujGnmAk76GNHQ0XYf0KH/kPHRJdxzKH7EXsXfU8pfnwI0VCp
	 6CgaTFCim2mdAoOGuFQwn4hNypNcIltJAO9BcNFVljfDTF2K/HC58zE44ZnsKspZ9beoa
	 ehkYngquK2Q7Uszr9PQpdx+tJ+5QcgqHX9HO0oWNOoxqUsSw1d2AvaIoBn+f/kkPeGbIh
	 pDp8AvCYglunOJMWBmmEfjMFC5CBCHc3fZq6B/DUyc6K6pUJNIOfeZznwoVQ8blUl5A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798656605;
	h=Received:DKIM-Signature:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=uN/a8SGLWtDLvYTpOW5H4KuMxgzGxWYh1PEFIWkhf3o=;
	b=jU4sPaB9zbpajr9oPc5I5u7H2n5u0hFrM/UPfyl23oJirMvXygipJFvlY7VbA7v55Y3Z
	 XgrCwzQjCKubK+ZohJEU4/m/ReKmxoS8fIZvAOHtIGLXS70fMPy0WEltmpsSQcsDrp22f
	 7PSVK87rPgHuma0q35D43Y8ELjEwUuUmE09BYmfqpzaVRyvE/4qSC4vBxDA4KfyTaEMEs
	 i9aRMLekInkSUAU7TVdOSkrBUNBvfUrD5mjcP/mKpjr/h3k5u0j09ZLNtFcM/DBVnoWcS
	 MpwjJy+N+Oum4tU48lpkwFQw7gZheymXMt8uhaYoGaxJCgUOn46ZQ5emaf5QNAOcQpg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Yb4hfEgK;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 86CEB606A31F
	for <mptcp@lists.linux.dev>; Wed, 30 Dec 2026 18:50:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Yb4hfEgK
Received: by smtp.kernel.org (Postfix) with ESMTPSA id F167B1F000DA;
	Wed, 30 Dec 2026 18:50:04 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798656605;
	bh=uN/a8SGLWtDLvYTpOW5H4KuMxgzGxWYh1PEFIWkhf3o=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc;
	b=Yb4hfEgKgohtHD2XIFVAwzaPY2eVwtMrtp2QvZhFYNtQ4iVvZbTyp3bcJbX/4uVsj
	 KjLyu61DwykhtUNvTvQDoyMbKhsik1QXB1Nw+3QE5yDtvUz6vrgB9ow3S1tKKt+Uec
	 NBEnS/O8zLRfumKa9nlO67ojK/E5KMq6v8iSM0ZaYlEBYnG+fDsJddTePKe0tBVjOs
	 iFGDfeWGLaJDcF4uAUgvO+grIJUHhj6K087FahZgDiB3xyEPDRcVSjuoP3Ke2w37lG
	 XMGeoqgDxa7lOnqC0+OABhUSH+mBpBoY+QBSvlR0kDujr4UW2ldp+DKAPwnQx5JIRM
	 YXvghwtYHwLeQ==
From: "Matthieu Baerts (NGI0)" <matttbe@kernel.org>
Date: Wed, 30 Dec 2026 19:49:44 +0100
Subject: [PATCH mptcp-next mptcp-net v11 11/21] mptcp: pm: userspace: no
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
Message-Id: <20261230-mptcp-pm-userspace-id0-case-v11-11-22f201fcdea3@kernel.org>
References: <20261230-mptcp-pm-userspace-id0-case-v11-0-22f201fcdea3@kernel.org>
In-Reply-To: <20261230-mptcp-pm-userspace-id0-case-v11-0-22f201fcdea3@kernel.org>
To: MPTCP Linux <mptcp@lists.linux.dev>
Cc: "Matthieu Baerts (NGI0)" <matttbe@kernel.org>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=6178; i=matttbe@kernel.org;
 h=from:subject:message-id; bh=VDqd1uXnnTxHOuXLZGScxM6dGy4mL3l86p0ZK95BXrQ=;
 b=owGbwMvMwCVWo/Th0Gd3rumMp9WSGLJNg3x+2q75PLcskmXWr0A9th9fBU7YfRdye9tbdEFfW
 iUnxehfRykLgxgXg6yYIot0W2T+zOdVvCVefhYwc1iZQIYwcHEKwES0zzL897q1ev7Mm0p5V5gr
 Dm2Lvnin0m9pg6vLXFW1jp3p7vychxn+B/+9Yuwj8+Pm3yMl/I3ynw49+apWd+XnfNcv+eeZ+69
 MYAMA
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
v11: rebased. Note (Clashiko): when getting an address, the error is the
     same as with a wrong token or ID: "address not found". Not new.
---
 net/mptcp/pm_userspace.c | 60 ++++++++++++++++++++++++++++++++++++++++--------
 1 file changed, 51 insertions(+), 9 deletions(-)

diff --git a/net/mptcp/pm_userspace.c b/net/mptcp/pm_userspace.c
index 77d2ca6bf30d..439ea570aa77 100644
--- a/net/mptcp/pm_userspace.c
+++ b/net/mptcp/pm_userspace.c
@@ -219,6 +219,22 @@ static struct mptcp_sock *mptcp_userspace_pm_get_sock(const struct genl_info *in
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
@@ -256,14 +272,18 @@ int mptcp_pm_nl_announce_doit(struct sk_buff *skb, struct genl_info *info)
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
@@ -273,9 +293,11 @@ int mptcp_pm_nl_announce_doit(struct sk_buff *skb, struct genl_info *info)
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
@@ -323,7 +345,10 @@ int mptcp_pm_nl_remove_doit(struct sk_buff *skb, struct genl_info *info)
 
 	sk = (struct sock *)msk;
 
-	lock_sock(sk);
+	if (!mptcp_userspace_pm_lock_sock(msk, info)) {
+		sock_put(sk);
+		return err;
+	}
 
 	spin_lock_bh(&msk->pm.lock);
 	match = mptcp_userspace_pm_lookup_addr_by_id(msk, id_val);
@@ -408,7 +433,10 @@ int mptcp_pm_nl_subflow_create_doit(struct sk_buff *skb, struct genl_info *info)
 	if (!entry.addr.id)
 		entry.addr.port = 0;
 
-	lock_sock(sk);
+	if (!mptcp_userspace_pm_lock_sock(msk, info)) {
+		err = -EINVAL;
+		goto create_err;
+	}
 
 	spin_lock_bh(&msk->pm.lock);
 	if (msk->pm.extra_subflows >= MPTCP_PM_MAX_EXTRA_SUBFLOWS) {
@@ -548,7 +576,11 @@ int mptcp_pm_nl_subflow_destroy_doit(struct sk_buff *skb, struct genl_info *info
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
@@ -613,6 +645,11 @@ int mptcp_userspace_pm_set_flags(struct mptcp_pm_addr_entry *local,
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
@@ -623,7 +660,6 @@ int mptcp_userspace_pm_set_flags(struct mptcp_pm_addr_entry *local,
 	}
 	spin_unlock_bh(&msk->pm.lock);
 
-	lock_sock(sk);
 	ret = mptcp_pm_mp_prio_send_ack(msk, &local->addr, &rem, bkup);
 	release_sock(sk);
 
@@ -658,7 +694,9 @@ int mptcp_userspace_pm_dump_addr(struct sk_buff *msg,
 
 	sk = (struct sock *)msk;
 
-	lock_sock(sk);
+	if (!mptcp_userspace_pm_lock_sock(msk, info))
+		goto out;
+
 	spin_lock_bh(&msk->pm.lock);
 	mptcp_for_each_userspace_pm_addr(msk, entry) {
 		if (is_init_id0(entry) || test_bit(entry->addr.id, bitmap->map))
@@ -673,6 +711,7 @@ int mptcp_userspace_pm_dump_addr(struct sk_buff *msg,
 	release_sock(sk);
 	ret = msg->len;
 
+out:
 	sock_put(sk);
 	return ret;
 }
@@ -691,7 +730,9 @@ int mptcp_userspace_pm_get_addr(u8 id, struct mptcp_pm_addr_entry *addr,
 
 	sk = (struct sock *)msk;
 
-	lock_sock(sk);
+	if (!mptcp_userspace_pm_lock_sock(msk, info))
+		goto out;
+
 	spin_lock_bh(&msk->pm.lock);
 	entry = mptcp_userspace_pm_lookup_addr_by_id(msk, id);
 	if (entry) {
@@ -701,6 +742,7 @@ int mptcp_userspace_pm_get_addr(u8 id, struct mptcp_pm_addr_entry *addr,
 	spin_unlock_bh(&msk->pm.lock);
 	release_sock(sk);
 
+out:
 	sock_put(sk);
 	return ret;
 }

-- 
2.55.0

