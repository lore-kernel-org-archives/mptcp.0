Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798110767;
	b=e+HgLD4MP5jBaK+eL3RGx9UhH16SlyhZv23+c5y05b8enLmBVpBQ/Z8SGCBcJ4N/yfm4
	 rqZAH/3BeO4K8z6/OEQ3lkaIBLCMCAiB/7D4ihoTg2PWU3uFOGb1eNneI+lLuhl6Z4XGI
	 0MC1oPl32EzLB+M3D+pDRyVyKsa6WypHwyc1MfGP4TbEqn6qm0jnAXCJsxTyW3QLt7zzt
	 9zu3+bVVXwodtkSX6dGxKCfwNv6hJrlMxS+5sbsQZydrY+YWHOQj2p95dTXHYbMnLnvgp
	 yQ0JoN4PBFjaMT9H1jKpISYgn/SHkkDNn1DFG8/c8Rr/fCPEi5rHSsLiOwQJoKuDtIA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798110767;
	h=Received:DKIM-Signature:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=SrDEETaaoA4Sa+N0CUYSf7HFVvBCxwazFVcp5vzHXwE=;
	b=sRhsXgvQ5ks4BJobLwptts8nbry/y9m3UcREA9OGuvhXTyUhsBBh5NpP+Ar16tTHXkZx
	 gnQ5VmGNc0Si+EZM18/6qWDjKRQiDp7KkdFcv8FxsKuG5DNWMQnPTRWGlj9YBI4dLS7/E
	 iJGIUvteBKKpE8vkCOfm4hwq+iRJBQwIiQPybSGYrSYAG0xDrihek9y/5Zo2lomlsnXBq
	 wkQhrjiVc2tmxjb46nIAy9Vvt/b69hbUAZGrYWvYI8Kt4IqOLLt0irzTcsGQuytTyJt69
	 D7h87wfTjTUMXCIgGM0yk/AFAeCEzQUra97M2eTWXmR5MBpAoLje1w0Pa+Mp/pl9tBQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=aMgalUuW;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DEC92606A31A
	for <mptcp@lists.linux.dev>; Thu, 24 Dec 2026 11:12:47 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=aMgalUuW
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 109101F000D9;
	Thu, 24 Dec 2026 11:12:46 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798110767;
	bh=SrDEETaaoA4Sa+N0CUYSf7HFVvBCxwazFVcp5vzHXwE=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc;
	b=aMgalUuWceKT5eZW0B+7mFp+WMJ0DPIDkNE/0kiyO3DtxdfUkYuxUEj0zEo5zhEJ1
	 ZvaVBq+++tKuRFjJMKOea/5nmIHvXuKH/XRPUdcghrf5MI5PgG3sz7BddfJyOsle/1
	 Nk7wmadgLS5SHil3jvpCix3qFClM87w/Ehn4if+BLaFauxr3d5HrgOhHZRxaIa7sNT
	 ToM1PXI6nKTDqqAIsxCPD59LC++imO4IDSUBuXO16CUFa9ac6HVdVBD46kEgHlDl+6
	 EcemtLFZ/og2jn8F8p/HUEethOX3EK0zU+DPFnZ3YSYsN79iBkbPS0v5aOUVeEe44Q
	 DStqTYdLX/2rw==
From: "Matthieu Baerts (NGI0)" <matttbe@kernel.org>
Date: Thu, 24 Dec 2026 12:12:02 +0100
Subject: [PATCH mptcp-next mptcp-net v9 09/19] mptcp: pm: userspace: no cmd
 after a disconnect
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
Message-Id: <20261224-mptcp-pm-userspace-id0-case-v9-9-b2d3d2611e5b@kernel.org>
References: <20261224-mptcp-pm-userspace-id0-case-v9-0-b2d3d2611e5b@kernel.org>
In-Reply-To: <20261224-mptcp-pm-userspace-id0-case-v9-0-b2d3d2611e5b@kernel.org>
To: MPTCP Linux <mptcp@lists.linux.dev>
Cc: "Matthieu Baerts (NGI0)" <matttbe@kernel.org>
X-Mailer: b4 0.17-dev
X-Developer-Signature: v=1; a=openpgp-sha256; l=5408; i=matttbe@kernel.org;
 h=from:subject:message-id; bh=FHMpUJOgI9srVGoK+rXeGzWXjmPkubFJJDZYTxwe1Po=;
 b=owGbwMvMwCVWo/Th0Gd3rumMp9WSGLJ1/smZpJ4t7tIsZmA34rYIufP4Ro3ii12pa6d26f102
 6n3Kb61o5SFQYyLQVZMkUW6LTJ/5vMq3hIvPwuYOaxMIEMYuDgFYCKzTRkZ/ls5LSmWsf1rvoLt
 cRP3YovtW/166jwS7+n8axO5ahtcxvA/q+f/W5P6Ag3Gt1e3X+rpqLg3+2OLD4e1VETtle7mM/E
 8AA==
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
thanks to its token. This is done for all the commands, except
MPTCP_PM_CMD_GET_ADDR, which only reads the list of addresses. The lock
then has to be taken before modifying this list.

This race has been found by an AI code review agent (Clashiko). It has
been reproduced with each command, by adding a delay before taking the
lock, with an application calling connect(AF_UNSPEC), then connect()
again with the same socket.

Fixes: 9ab4807c84a4 ("mptcp: netlink: Add MPTCP_PM_CMD_ANNOUNCE")
Signed-off-by: Matthieu Baerts (NGI0) <matttbe@kernel.org>
---
v9: new, for a pre-existing issue found by Clashiko. For mptcp-next: not
    urgent.
---
 net/mptcp/pm_userspace.c | 58 +++++++++++++++++++++++++++++++++++++++---------
 1 file changed, 48 insertions(+), 10 deletions(-)

diff --git a/net/mptcp/pm_userspace.c b/net/mptcp/pm_userspace.c
index 3fd0eb96e201..6e8332b9daf5 100644
--- a/net/mptcp/pm_userspace.c
+++ b/net/mptcp/pm_userspace.c
@@ -225,6 +225,22 @@ static struct mptcp_sock *mptcp_userspace_pm_get_sock(const struct genl_info *in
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
@@ -262,14 +278,18 @@ int mptcp_pm_nl_announce_doit(struct sk_buff *skb, struct genl_info *info)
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
@@ -279,9 +299,11 @@ int mptcp_pm_nl_announce_doit(struct sk_buff *skb, struct genl_info *info)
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
@@ -329,7 +351,10 @@ int mptcp_pm_nl_remove_doit(struct sk_buff *skb, struct genl_info *info)
 
 	sk = (struct sock *)msk;
 
-	lock_sock(sk);
+	if (!mptcp_userspace_pm_lock_sock(msk, info)) {
+		sock_put(sk);
+		return err;
+	}
 
 	spin_lock_bh(&msk->pm.lock);
 	match = mptcp_userspace_pm_lookup_addr_by_id(msk, id_val);
@@ -414,21 +439,23 @@ int mptcp_pm_nl_subflow_create_doit(struct sk_buff *skb, struct genl_info *info)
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
 
@@ -437,6 +464,9 @@ int mptcp_pm_nl_subflow_create_doit(struct sk_buff *skb, struct genl_info *info)
 		spin_unlock_bh(&msk->pm.lock);
 	}
 
+release_sock:
+	release_sock(sk);
+
  create_err:
 	sock_put(sk);
 	return err;
@@ -545,7 +575,11 @@ int mptcp_pm_nl_subflow_destroy_doit(struct sk_buff *skb, struct genl_info *info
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
@@ -610,6 +644,11 @@ int mptcp_userspace_pm_set_flags(struct mptcp_pm_addr_entry *local,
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
@@ -620,7 +659,6 @@ int mptcp_userspace_pm_set_flags(struct mptcp_pm_addr_entry *local,
 	}
 	spin_unlock_bh(&msk->pm.lock);
 
-	lock_sock(sk);
 	ret = mptcp_pm_mp_prio_send_ack(msk, &local->addr, &rem, bkup);
 	release_sock(sk);
 

-- 
2.55.0

