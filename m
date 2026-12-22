Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797952470;
	b=jqhXm75Zlo/lKOVkH8pokrGzUXrBd8n8AuZlyq29+4vcQNMVvN3iA12VAHeAwSpVJfan
	 4K30e9RyFeUZsxhd2Y4FnFV1Spl7frOkHjwdWdW+lCOT/IsmI0rSb11tPTl0PIcXgQBGe
	 wycCT+uWPD2dmzNCwxnrhcxNpSWtcAf/9H+WW3BGiqYW44H50Tq8Py58UQocxiu9MtjRl
	 59lnB4egsAMoPNbIXLCIRb5aAXHpOiuaPIfy5IHkj1D561om1a8YdZJ37T+jJvxcWREno
	 Ktn4vx3fWGR5Y3oXm4jXfPatgQ7sjYMwMhp/lnpQhb2SqxubrJ2fQ9kE5jdGZQ57yOw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797952470;
	h=Received:DKIM-Signature:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=f6GSChYXtbVnp5WhdSYbfdh3WNYjflYJEL9OCLmZ/eU=;
	b=OKDHehwhY7KNo01n2OuC1VQViZZxVgiPYxwHvUMgcLp75+TKovgqtpfw+py3r0IocSJP
	 o3/d5UCzOO0sHr6x0CvOM9zdbrdpWIuLJ5O5/EztN9OfI1JdMDQ1KN/bVJlVoLSRT3vy6
	 Qj1zYxLKDN0Dq5PT4l0PpiG+4u1aE4VoV1eTxpKqiSiThsv4OTyhh5cnIAgfzq/hmWQbl
	 QXYLqQVAnUTOeWjIvKoLYmsmkc75/qYwdj3ZG4U3oTtmRG8B5qHEDkw5/O7SHkTTrDXuK
	 r4bp/3A/R/rIK1aTG2/tUZC5FXmhMr5Vgi44l82zqDSFV2MqYB9ytMrxp0x71ro5U2A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=f5AH8bdC;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 137D0606A336
	for <mptcp@lists.linux.dev>; Tue, 22 Dec 2026 15:14:29 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=f5AH8bdC
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 1ACB51F000E4;
	Tue, 22 Dec 2026 15:14:28 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797952469;
	bh=f6GSChYXtbVnp5WhdSYbfdh3WNYjflYJEL9OCLmZ/eU=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc;
	b=f5AH8bdCC/YKbWB/DbQ43Ui4Pjx4gfeb09XhCfH5QnPN5eTZ2j97yInTiHHiA35jT
	 Afvn0WvvKAMmEAwOvwH/mxzcHkX6GRJUh0Qpzc7Kq//uEEh4xEnVICr5vBchqMrCT7
	 +uCFDAJD8JFEZ5z5qBBD2UtpAIxmQzlYVjSEYeuNShIK9eyK2B4spLKNZSvF06S9p2
	 fg1p+tE5ZesJLUf4EhKhggKrVSd+2E5BWXMbRWenNGBKaVhg2Q/Kihz43unk4GvjPo
	 rAjeAnY9HZuT6ECA7b9n8ih5+nw0ynRziBjwIcKGzRmHt5PU2JMovqWdGAlTbW1so5
	 V3fb2EcQRez5Q==
From: "Matthieu Baerts (NGI0)" <matttbe@kernel.org>
Date: Tue, 22 Dec 2026 16:13:08 +0100
Subject: [PATCH mptcp-net v8 07/16] mptcp: pm: userspace: allow announcing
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
Message-Id: <20261222-mptcp-pm-userspace-id0-case-v8-7-4fe2ae8655ec@kernel.org>
References: <20261222-mptcp-pm-userspace-id0-case-v8-0-4fe2ae8655ec@kernel.org>
In-Reply-To: <20261222-mptcp-pm-userspace-id0-case-v8-0-4fe2ae8655ec@kernel.org>
To: MPTCP Linux <mptcp@lists.linux.dev>
Cc: "Matthieu Baerts (NGI0)" <matttbe@kernel.org>
X-Mailer: b4 0.17-dev
X-Developer-Signature: v=1; a=openpgp-sha256; l=3317; i=matttbe@kernel.org;
 h=from:subject:message-id; bh=XQDwhW/Z5vqm9eiXt/8lxU8EGPDiqlD9aB14DksAGlo=;
 b=owGbwMvMwCVWo/Th0Gd3rumMp9WSGLK1Jh8rEt9fGXjCkqEgfZc7y5wVQtt/vJh4tmqi5+0kh
 t3zb9036ihlYRDjYpAVU2SRbovMn/m8irfEy88CZg4rE8gQBi5OAZgI/2KG/3lxxxf+3TX7Tm0N
 4/ETRbW7njy8f3Xlt2OChQmOu64ti1zF8D9efnvOOteVh2SdRP/wxbO92TRz/0PbIu2Yz0/nyZe
 VHuQHAA==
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
The flags of a known entry are not updated when it is announced: same
with the other IDs, MPTCP_PM_CMD_SET_FLAGS is there for that.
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
index b2f36daf1616..073d59d82263 100644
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

