Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798110766;
	b=Ffc/wvQmBWEeFl8nD3MHFWQpNxcqWbfr6l+bmd7RL8FOYv3opURaF4VlCNPG6rxP31gF
	 xTHbQl93gLQnHa2GYnGCjHa9YGIHuDvJ1igalYapgQVckSDra2tzWXSBOg0kzL+013af+
	 gICsZbSd4JyVKzCsITR5a6f13kBa5tPNTyO2/0A6MtYBw9pFh5S9QeZgCe5iM5a2JaruT
	 8IzM296zzevUmedeLU+SKQ7fOOmZ8PvrIIfxNlSaUts8LYDWBFPuS7GJf/Qct/UB0ofi6
	 ytm/mBrn5aCEeQX0Cv99TmGjPdZr+voF8yXwsQkKtuUiXzy25j6ja0XLNdaXzvUe3YA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798110766;
	h=Received:DKIM-Signature:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=bpaaBEmKrWiAWeizptMGLkhmXaBeTKVr65lt0syHbwg=;
	b=qi7FOgVBugdZ83qTxC4IkotWB8rgoDi5dW05Srt5u8Zi1cdNsFPlRG0P+5OxLBkCUyIV
	 eknqBJeOe9Gmgp8X1kGAeQaHKSFWbvzR2+jdut4W5ZgYys7luPsnsB+Ul9VFm/B1rU/4P
	 VvRnEczoL0mDvJy+zsfPxvTg+g1LDMfjgVbaTN4L3djFFLj1MNOkz/40/wb+NWGXBKZeB
	 cRVcEDC7iuUQZ9XdgUmQXQvB8RYqYXCNOS3Ob+qaWmvp+D/Py6tX6T/RwDGeyy6anDvJ3
	 u6lWe1DvgDJ+TgkcMUtE1nAPCqZ10C9pacTtfphuwpKypewFThtF55z0lzoJwbjBEAw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=bX7AGk6V;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F2F42606A31A
	for <mptcp@lists.linux.dev>; Thu, 24 Dec 2026 11:12:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=bX7AGk6V
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 68EAF1F000D9;
	Thu, 24 Dec 2026 11:12:45 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798110765;
	bh=bpaaBEmKrWiAWeizptMGLkhmXaBeTKVr65lt0syHbwg=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc;
	b=bX7AGk6VbG3xA7e9bYBLjUc1Soivl763PWtQYWPNifgpBa971QxOYr1rNm018WK8l
	 baeof4xLtxzuWv6C5szHlzX8kL+xy7ooSyBVvHJMWrcby8xR0n3bHWf3UyMsiLT704
	 /y6JhX+t/as1DW2G/4oijPLqc202RvOswM3fGEjPSkXRo3cbYYPhXV8CRi4INlZH5q
	 XuyxFi1DOrcZqUS6QHaNzHNL79C99YhK8axf+XtgyM4FMHndejssERlRBt1yaMKKv/
	 ulEYrG01qFSDwi/+AjInUq5gL9KbMUH1yTLWNq4CLnPqjwfsJnxlTMT/ELguyy3JQN
	 LUIt4PiOglnPg==
From: "Matthieu Baerts (NGI0)" <matttbe@kernel.org>
Date: Thu, 24 Dec 2026 12:12:00 +0100
Subject: [PATCH mptcp-net v9 07/19] mptcp: pm: userspace: allow announcing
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
Message-Id: <20261224-mptcp-pm-userspace-id0-case-v9-7-b2d3d2611e5b@kernel.org>
References: <20261224-mptcp-pm-userspace-id0-case-v9-0-b2d3d2611e5b@kernel.org>
In-Reply-To: <20261224-mptcp-pm-userspace-id0-case-v9-0-b2d3d2611e5b@kernel.org>
To: MPTCP Linux <mptcp@lists.linux.dev>
Cc: "Matthieu Baerts (NGI0)" <matttbe@kernel.org>
X-Mailer: b4 0.17-dev
X-Developer-Signature: v=1; a=openpgp-sha256; l=3456; i=matttbe@kernel.org;
 h=from:subject:message-id; bh=pq3aJVuAuU2SB1RAzRy2B9MKlA0kTyYh0QW1uxI7uAA=;
 b=owGbwMvMwCVWo/Th0Gd3rumMp9WSGLJ1/smWx1Y/KXB/HBesEP57Pt/Pmc5LpO8eXfuBQ+wUy
 623Cqy3O0pZGMS4GGTFFFmk2yLzZz6v4i3x8rOAmcPKBDKEgYtTACaiVMHIsM9e5P2VE5GX13z+
 8Vmyw+b2fv6st/kNh0+urfm4Qm6KihAjw6nLX4Re/fsk0XzztfjCnDmqpXHask8+zjLQki79pfl
 oPQMA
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
Not new: no error if the ADD_ADDR cannot be queued. It is sent later if
a previous one is still pending, or not sent in memory pressure.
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
index e9b945f3d857..3fd0eb96e201 100644
--- a/net/mptcp/pm_userspace.c
+++ b/net/mptcp/pm_userspace.c
@@ -247,7 +247,10 @@ int mptcp_pm_nl_announce_doit(struct sk_buff *skb, struct genl_info *info)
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

