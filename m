Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798546072;
	b=VD/Z1KFpxN0zhuVwJ2q19R2O0T7AjgvObLggvm1Uon6nShqvs28gepag6jr2DhJNHQTR
	 D9GpyjzrgGlT19EPpTnKhKbJx3y/AxleVQep7dfNfycTyramLJRxmzfl7MyNt8oVi2eM/
	 kl2J/qWc6b1u6/0TxPD37aF1xMIswXZcW53FRoV2UD5YMvIseQ0PaX3z9ZRzlYEhPxGJB
	 YtHdtNgedKQKHnr65IcBM78ga9DZqY/C39pBORkSu7ezv5uslmbWyT0eEX8RS8ygbOiCb
	 g+ix2ZUdjCSou8YbCUqOH9ra3gXZL2VfhXzNZHEWsJ1YoWaNHkfEg+bw8RG10i6jkAQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798546072;
	h=Received:DKIM-Signature:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=fP5oVjajFwrYEMiPHBhxPcgyPMCKTuxNn7dEBaRlgaA=;
	b=ZreIBQZO2QZcjlP0T32eUA7zGiUOCIdBxmLAMiYTX44IHInhXX0uRYOM/kTuztquj8M8
	 V33w4U7BLcemHBydmsau6SkjOD+ABfdkTc9a1Y++UyCpxUT5MBlYwtGg5Ici1IOGRfrBz
	 aXezdDPZhHsYPxcmLOmXhg8cNcCz6bRX0JN72wAfLBXDxWzBn7NHwCJfkELoHucNj+7Tk
	 6GRp93j52JDtsFn1/YZQtJ26bZyMayt/wFAcrNqDnoyuPoWzIyHsfESUsqNGsZ0UoYphY
	 62waG/n7hu+rdIOc0ocH3WWTl4tlNEOUaZjnqSKFZr5E76xCzlcsPUizZfVlSspoTAw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="J+/NMXoX";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E3FF4606A330
	for <mptcp@lists.linux.dev>; Tue, 29 Dec 2026 12:07:51 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=J+/NMXoX
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 21AEF1F00AE7;
	Tue, 29 Dec 2026 12:07:50 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798546071;
	bh=fP5oVjajFwrYEMiPHBhxPcgyPMCKTuxNn7dEBaRlgaA=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc;
	b=J+/NMXoX8dMIF6wyUYLVPB5iBLkZ0MHdvagHtOsaw4eEHSRRzOp9h7IxqolcgA1fZ
	 fLL4ZvPf/iDNHTcxPKZTTzUDUm2J+5rPj69TwEs8ziLaRX27uLCsjrZ44qaL0lfkyc
	 n4fxVhGEnaAbKX55IjKd1CF21MYza+xNRIX+ukqMltohgZE9IIhElR3PcRBunBA2Va
	 6WCV1Vm/6x66/BditSfRiv9xJJ3QEZEUuQLcZv5nqxidpgxZ8XhntRyaRxpoxAFBSf
	 66rTT/Q7T3vswSm7Nv47bQ3nEGbKL2LWSeYqHzG/aNfs3C8+/O3WITQ5mTcHAVm2zQ
	 iqnTwDYDKcgTg==
From: "Matthieu Baerts (NGI0)" <matttbe@kernel.org>
Date: Tue, 29 Dec 2026 13:06:12 +0100
Subject: [PATCH mptcp-net v10 07/19] mptcp: pm: userspace: allow announcing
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
Message-Id: <20261229-mptcp-pm-userspace-id0-case-v10-7-446ff86ebfbd@kernel.org>
References: <20261229-mptcp-pm-userspace-id0-case-v10-0-446ff86ebfbd@kernel.org>
In-Reply-To: <20261229-mptcp-pm-userspace-id0-case-v10-0-446ff86ebfbd@kernel.org>
To: MPTCP Linux <mptcp@lists.linux.dev>
Cc: "Matthieu Baerts (NGI0)" <matttbe@kernel.org>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=3580; i=matttbe@kernel.org;
 h=from:subject:message-id; bh=MehwlCubkAoWMCiTdaKGQQca6OxpQAYmPWaw9zSrj+E=;
 b=owGbwMvMwCVWo/Th0Gd3rumMp9WSGLKNF3W0bbG8K8YSnBPNW+kleOK04Bz1POHGxhvOG1hXL
 lW7/ce9o5SFQYyLQVZMkUW6LTJ/5vMq3hIvPwuYOaxMIEMYuDgFYCL/fzIy3DulkpVdrrRa/6hv
 2MEde/aeee79bWu794p/SXNbORV8yxgZDu6w6p197LijT9Gef5J6KWnMLUdcVB0rJ3W3dU3fm+T
 NBQA=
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
index 3d3fe88abf14..198d6bddf8ba 100644
--- a/net/mptcp/pm_userspace.c
+++ b/net/mptcp/pm_userspace.c
@@ -246,7 +246,10 @@ int mptcp_pm_nl_announce_doit(struct sk_buff *skb, struct genl_info *info)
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

