Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798656603;
	b=KJQuWFlWG0z5fLHjP4WxJC+3CJr76IIbeAWcFEDp781pjzVD2HoFaRbM/8axF0XNh6N5
	 ItIJVL78haG7jwPbmpMGJfIL5m3FzDg0Cj2Wl+Ah3BOAtsL4eROJBBYSBV4ClPcoGxk+6
	 2pDFywDUTpJ2rsQo38TD9GDK8h7+KI0Ocqd8L9yJ8lPjlaNWiRo6NxolgiSFL5dxdTogx
	 hVV+8X/LqCSQ6wMi2ffcg+pbG1WdtnVnG3iYiDWeNWx91pT0Jm6O/vBSl3SgLGZOlYExZ
	 ofyTebpZTz/gIm1I93pSodHj0Qoo6gbeoATt2uURva7e1UmLZ++L5cWhXPLumR1bPmw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798656603;
	h=Received:DKIM-Signature:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=PZSxdplaPVV1kfzaeYT3Re1r3N/A6kFUhfyGdd+Oack=;
	b=SD5zOxF8Qa+lq3wINVM3SCnAXqTN7tR2HFLCYLUqtNzvQyllsuBGnWRV8KRe2p4wrmyw
	 qBd9MW3+BNdo5ljVKRg+N7Kwsp7cRG+VtTarU8kBOP1IoF4KvbuKDNfA1F81tQBOZ/RIc
	 Wj21VYvlWl9ff2D43ysBPQKszaWYQLVS9YFPwdJMEsFSF8HBVTKE41uoXubBT3yR6u9a9
	 Od9iOA/shXKd2hkHcsuNlVzhd0xevvBMil74TpH7Ad9ztrA4c7UwN7l6YRdaNv92QrBuo
	 10L4m84PinJZQEM/jjCmIhIBePjUdCI13ih/Yh9dvNqjdwIx5jpALf9rTVF/w930XDg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=LL8qXIC5;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1A095606A31F
	for <mptcp@lists.linux.dev>; Wed, 30 Dec 2026 18:50:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=LL8qXIC5
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 832061F000DA;
	Wed, 30 Dec 2026 18:50:02 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798656603;
	bh=PZSxdplaPVV1kfzaeYT3Re1r3N/A6kFUhfyGdd+Oack=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc;
	b=LL8qXIC5MJYqmjGE3927COlC1hXedjrOwQSrWbjSl7+tkogkK/m8jeH5HDu2+nHBM
	 HxHfmJgAYH3jVMA55DJ31zZW9l28gmkryHnQOMj+3FDFYInSwqg0HAHVeszT7hRVTH
	 RahyL5Its5Yn6V76MK0vK9JZxN4GX6ibLBNXXJwNbuvPy2sCgcVOkUvtDa2eNVV8Vt
	 UMb70NsFMV/8WvsZLw+abfD8S/UyH5dY3mjyHf3Fqe3DH3lhvdqm5D0X18p1ZKqtEV
	 f223ZtZVlxX3q12abbg3swATXXAAGfAoPMcyNAdBbNwhpoKTlILEIbS3F/Ji1Jy7YV
	 8McrDCTiU/b8A==
From: "Matthieu Baerts (NGI0)" <matttbe@kernel.org>
Date: Wed, 30 Dec 2026 19:49:41 +0100
Subject: [PATCH mptcp-net v11 08/21] mptcp: pm: userspace: allow announcing
 ID0 addr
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
Message-Id: <20261230-mptcp-pm-userspace-id0-case-v11-8-22f201fcdea3@kernel.org>
References: <20261230-mptcp-pm-userspace-id0-case-v11-0-22f201fcdea3@kernel.org>
In-Reply-To: <20261230-mptcp-pm-userspace-id0-case-v11-0-22f201fcdea3@kernel.org>
To: MPTCP Linux <mptcp@lists.linux.dev>
Cc: "Matthieu Baerts (NGI0)" <matttbe@kernel.org>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=3741; i=matttbe@kernel.org;
 h=from:subject:message-id; bh=R5nWtbDu9ZFEgFBbjydWzBziBMYTbk4UhvZz3FMsxG4=;
 b=owGbwMvMwCVWo/Th0Gd3rumMp9WSGLJNg7ymLirPv7ddaa9Va+SpZ4Ys/9ITcsQ3aey9HLe7+
 HnNjwWrO0pZGMS4GGTFFFmk2yLzZz6v4i3x8rOAmcPKBDKEgYtTACbi78LI8CQn352J83NUYfyZ
 JZyClakfVvj9OMB1yWKJ5wPXZgYPB4a/AtXPzxbIpHJZTL2lGrLoms7Hn484CrlaVef77OHeFDi
 bEQA=
X-Developer-Key: i=matttbe@kernel.org; a=openpgp;
 fpr=E8CB85F76877057A6E27F77AF6B7824F4269A073

It is valid to announce an address with the ID0, the in-kernel PM allows
to do that when re-announcing the initial IP address after having been
deleted.

So no need to have such exception. With the commit "mptcp: pm:
userspace: properly handle the ID0 case", the initial ID0 address is
present in the local addr list: if the ID is set to 0, but the address
doesn't match with the existing one, an error will be returned by
mptcp_userspace_pm_append_new_local_addr().

The ID still has to be explicitly set, not to use the ID0 by mistake.
And like with the in-kernel PM, an address with a specific port needs
another ID: the ID0 entry doesn't have a port, and it would then no
longer be possible to create a subflow with this ID.

Note that this patch depends on the one mentioned above, and on "mptcp:
pm: userspace: no ID0 exception for RM_ADDR", to completely remove the
announced address.

Note that once removed, the ID0 entry could be replaced by another IP
address. The RFC8684 doesn't specify this specific case with ID0, but it
says [1]: "A host wishing to replace an existing Address ID MUST first
remove the existing one". In these unclear conditions, better to let the
responsibility to the userspace daemon to pick the same IP or another
one, similar to what was in place before.

The same applies when there is no ID0 entry yet, because the daemon did
not wait for the "created" event, or when its allocation failed, in
memory pressure: the list of local addresses doesn't tell the difference
with an entry that has been removed. In the first case, the address
announced by the daemon is then kept for the ID0 when the connection is
created.

Fixes: 9ab4807c84a4 ("mptcp: netlink: Add MPTCP_PM_CMD_ANNOUNCE")
Link: https://datatracker.ietf.org/doc/html/rfc8684#section-3.4.1-13 [1]
Signed-off-by: Matthieu Baerts (NGI0) <matttbe@kernel.org>
---
sashiko: check the next patches before pointing at existing issues.
If the ID0 has been linked to another address, a new subflow using the
initial one gets a new ID: see the previous patch.
The flags of a known entry are not updated when it is announced: same
with the other IDs, MPTCP_PM_CMD_SET_FLAGS is there for that.
Not new: no error if the ADD_ADDR cannot be queued. It is sent later if
a previous one is still pending, except with add_addr_timeout=0, or not
sent in memory pressure.
If the ID0 is linked to another address, a peer using the in-kernel PM
only echoes this ADD_ADDR: up to the userspace daemon.
v2: Add note about re-using the ID0 with another address (Sashiko)
v5:
 - Moved after "no ID0 exception for RM_ADDR", for the bisection.
   (Clashiko)
 - Name the patch it depends on, for the backports. (Sashiko)
v6: describe the cases of a missing ID0 entry. (Clashiko)
v7: describe what happens to an ID0 entry added before the "created"
    event. (Clashiko, Sashiko)
v8: only accept the ID0 if it is explicitly set, and without a port.
    (Clashiko, Sashiko)
---
 net/mptcp/pm_userspace.c | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/net/mptcp/pm_userspace.c b/net/mptcp/pm_userspace.c
index 150fe25810b5..77d2ca6bf30d 100644
--- a/net/mptcp/pm_userspace.c
+++ b/net/mptcp/pm_userspace.c
@@ -241,7 +241,10 @@ int mptcp_pm_nl_announce_doit(struct sk_buff *skb, struct genl_info *info)
 	if (err < 0)
 		goto announce_err;
 
-	if (addr_val.addr.id == 0) {
+	/* The ID0 has to be explicitly set, and its entry has no port */
+	if (addr_val.addr.id == 0 &&
+	    (addr_val.addr.port ||
+	     !nla_find_nested(addr, MPTCP_PM_ADDR_ATTR_ID))) {
 		NL_SET_ERR_MSG_ATTR(info->extack, addr, "invalid addr id");
 		err = -EINVAL;
 		goto announce_err;

-- 
2.55.0

