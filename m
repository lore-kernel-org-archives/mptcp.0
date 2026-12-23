Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798044080;
	b=MXTvJSBgwM8LUMXzqpyqn6A5LoXgyflCVVqOXk5yQKgKftVZcJ45tvhdIPrbQuPmDT0I
	 JENX1lOyomxkfvnsrBjx3pGx1k5GZbMeM27XTH0s0JN/OS/6iltTjKygVBs+U55XJ5044
	 KRY+RepHdBBX0TXr1YM6oYEjdH3d0W+Elrhoet3/iiYbPqaeq0wFQy3PX6jG4vaZmEaD4
	 a9gvnQgwllFEhmF0q3u6IhSJ9wHp547Wqjq3rv7eJkLkWCal2Fh2GDS15xlXr8/9Pneys
	 FX/7XTMpQS9HOeAF8G1NGDKvn+ogaLeyymhSKgW83nv7Oq9xIyLuFEUhYP4FpdB6GTg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798044080;
	h=Received:DKIM-Signature:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=jLGx6xMdWWQTazmWnqhB3/u58STF0ausvMwyHGbgFa8=;
	b=D11U6raWZ+Lq50WSFNO8VIDQfhSrcjnqhihREcAmv8bZUoCyFhgH7WrrU9/eunvVW6rG
	 I0NLwuub7Hlc0UWah2wblHlWOmT5x98NJPXGlre7bD8le9p8PUDIs29UgxsEjAz3R50S2
	 ecrm1CPXFns6YcfGIbgGeKb5s0Cb+X1zM04VeByl8OD/D3y8EC2Gmwq0UqO27LjxmSOzu
	 ZveFb7GlC2HvVNymqOsY3w3qYu6PzFdyb51WrQAGuuaN6YmuTfMuyJwTbFBkbjNcz1gU9
	 IL53Ea1FhIhJ1RWZyO6Jyflt8O8buRobzUvwOdbtLBYwDL/M8SevHcjx99OEIRW8mSA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=bxYrVL2K;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0D624606A31A
	for <mptcp@lists.linux.dev>; Wed, 23 Dec 2026 16:41:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=bxYrVL2K
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 2B84D1F000DC;
	Wed, 23 Dec 2026 16:41:19 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798044079;
	bh=jLGx6xMdWWQTazmWnqhB3/u58STF0ausvMwyHGbgFa8=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc;
	b=bxYrVL2K4wMspIDH1jhgR8K0s+/c3Xnq0ucr7+NUGyIPNE8nK3XLvxihG4OUKGzQm
	 +nQG99f7C5yZfS5EeBm145ZA9c/qUSXJSF6ww5oC1byVa59Yn2VHbe+MLygAI3tn0r
	 PGOwQ9gfhfCppopweQenDMSVe59BkVogVDHIXSgGElvzdo3Tm6dw/WP/FUUfRHf8Q3
	 7ofxhDvjWJ6B9hzuCuBx86ZqOAqL3sjFc+u5E7svXSxrkCUwCWJK9A+z/O7uswIP+V
	 py4q2E7WhTlVE157HaLzp+EqsR3nO8OBJuNv6HuHIXMSLpANZutorGDrL/53WpqcWT
	 EHKnFqmNDDdkQ==
From: "Matthieu Baerts (NGI0)" <matttbe@kernel.org>
Date: Wed, 23 Dec 2026 17:40:37 +0100
Subject: [PATCH mptcp-net v2 14/16] mptcp: pm: userspace: cap
 extra_subflows on Netlink subflow creation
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
Message-Id: <20261223-mptcp-cmason-fixes-extract1-v2-14-92406df01764@kernel.org>
References: <20261223-mptcp-cmason-fixes-extract1-v2-0-92406df01764@kernel.org>
In-Reply-To: <20261223-mptcp-cmason-fixes-extract1-v2-0-92406df01764@kernel.org>
To: MPTCP Linux <mptcp@lists.linux.dev>
Cc: "Matthieu Baerts (NGI0)" <matttbe@kernel.org>, 
 Quanye Yang <quanyeyang@proton.me>, Tao Cui <cuitao@kylinos.cn>
X-Mailer: b4 0.17-dev
X-Developer-Signature: v=1; a=openpgp-sha256; l=3639; i=matttbe@kernel.org;
 h=from:subject:message-id; bh=Jrl3rnpLaDJqsdYmKeMpbOQHkVzcPuMMYNv/D2qGrm4=;
 b=owGbwMvMwCVWo/Th0Gd3rumMp9WSGLK1f85Xa1frahOJmWYYq9YTa2bDNO9+unAV38XAaZ77X
 S+rvd7YUcrCIMbFICumyCLdFpk/83kVb4mXnwXMHFYmkCEMXJwCMJHpdYwMk5fun/XkdYD/izn/
 F3P6zFyvp/K+6MJ9AbYVAjxsGvExHxgZTiv915yw/qh5cpL7djMbofdx0rP61RbOCLCpsEiujSx
 lBAA=
X-Developer-Key: i=matttbe@kernel.org; a=openpgp;
 fpr=E8CB85F76877057A6E27F77AF6B7824F4269A073

From: Quanye Yang <quanyeyang@proton.me>

mptcp_pm_nl_subflow_create_doit() also increments the u8 extra_subflows
counter without any limit: a client with CAP_NET_ADMIN can create more
than 255 extra subflows via Netlink and wrap the counter back to 0,
with the same effects as the MP_JOIN path now bounded separately:
the underflow guards warn on the next subflow close, and
mptcpi_subflows_total reported to userspace is corrupted.

Refuse the subflow creation with -ENOSPC once the counter has reached
the same limit as for the MP_JOINs. This is done before adding the local
address: it might already be known, e.g. used by other subflows, and it
should then not be removed when refusing the creation.

This address is still removed when the connect fails, which should
probably not be done unconditionally either, but this is a pre-existing
issue that will be addressed separately.

This issue has been reproduced by creating 256 subflows, then by
destroying one of them, via Netlink, without the previous commits:

  pm->extra_subflows == 0
  WARNING: net/mptcp/pm.c:673 at mptcp_pm_subflow_check_next+0x125/0x130, CPU#2: pm_nl_ctl/728

Fixes: e99c1ca89071 ("mptcp: pm: add WARN_ON_ONCE guards on extra_subflows underflow")
Link: https://lore.kernel.org/all/20260902-mptcp-pm-extra-subflows-v1-1-68540a866e5a@proton.me/
Closes: https://github.com/multipath-tcp/mptcp_net-next/issues/629
Signed-off-by: Quanye Yang <quanyeyang@proton.me>
Signed-off-by: Tao Cui <cuitao@kylinos.cn>
Co-developed-by: Matthieu Baerts (NGI0) <matttbe@kernel.org>
Signed-off-by: Matthieu Baerts (NGI0) <matttbe@kernel.org>
---
Changes in v2: use the new limit from the MP_JOIN path, and check it
    before adding the local address, not to remove a known one, nor
    another one with a different port. (Clashiko, Sashiko)
Since v4: new, from https://patch.msgid.link/20260904051150.1196427-4-cui.tao@linux.dev
    same Fixes tag as for the MP_JOIN path: before, the counter was only
    wrapping. Commit msg: how the issue has been reproduced.
---
 net/mptcp/pm_userspace.c | 26 +++++++++++++++++---------
 1 file changed, 17 insertions(+), 9 deletions(-)

diff --git a/net/mptcp/pm_userspace.c b/net/mptcp/pm_userspace.c
index 597261238d67..ca501078ace7 100644
--- a/net/mptcp/pm_userspace.c
+++ b/net/mptcp/pm_userspace.c
@@ -415,26 +415,31 @@ int mptcp_pm_nl_subflow_create_doit(struct sk_buff *skb, struct genl_info *info)
 		goto create_err;
 	}
 
+	lock_sock(sk);
+
+	spin_lock_bh(&msk->pm.lock);
+	if (msk->pm.extra_subflows >= MPTCP_PM_MAX_EXTRA_SUBFLOWS) {
+		spin_unlock_bh(&msk->pm.lock);
+		GENL_SET_ERR_MSG(info, "too many extra subflows");
+		err = -ENOSPC;
+		goto release_sock;
+	}
+	msk->pm.extra_subflows++;
+	spin_unlock_bh(&msk->pm.lock);
+
 	err = mptcp_userspace_pm_append_new_local_addr(msk, &entry, false);
 	if (err < 0) {
+		mptcp_pm_close_subflow(msk);
 		NL_SET_ERR_MSG_ATTR(info->extack, laddr,
 				    "did not match address and id");
-		goto create_err;
+		goto release_sock;
 	}
 
 	local.addr = entry.addr;
 	local.flags = entry.flags;
 	local.ifindex = entry.ifindex;
 
-	lock_sock(sk);
-
-	spin_lock_bh(&msk->pm.lock);
-	msk->pm.extra_subflows++;
-	spin_unlock_bh(&msk->pm.lock);
-
 	err = __mptcp_subflow_connect(sk, &local, &addr_r);
-	release_sock(sk);
-
 	if (err) {
 		GENL_SET_ERR_MSG_FMT(info, "connect error: %d", err);
 
@@ -443,6 +448,9 @@ int mptcp_pm_nl_subflow_create_doit(struct sk_buff *skb, struct genl_info *info)
 		spin_unlock_bh(&msk->pm.lock);
 	}
 
+release_sock:
+	release_sock(sk);
+
  create_err:
 	sock_put(sk);
 	return err;

-- 
2.55.0

