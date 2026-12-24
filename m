Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798110772;
	b=SYOeGAEFZp3khRJfI1eAbe1uYQDGlYrHqk77zS+iCZnQfgvcy8Viuqzwfq7lRKGTofPv
	 Jmr9wVOOWBb3+8t+gI+cr/F7THMU60seeGgJ9WAAvC3gU9dINE815Wg9wELWGSYIlod/s
	 Pg3RGhChfRIY8UgKvO5yBCnzKSnY3G7F31uv3QkVpkXCz8o4en4ecIX9A/Aak5XGHzNL4
	 Cx7XihUt0cX6VyoFzZTelfZsvq1aNtdFd05710JFJZ+QqtBn2up4C0Tujc78j/vgjh7rh
	 ClZsrGjpsnJkfcLaWoSY61acrSbtQxism/yK7h0Zu6SKssXM6cvefJAlgxYZdtScEtQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798110772;
	h=Received:DKIM-Signature:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=5ZcsODd1LCz4gCXthDiTtxJarurKanmWPnT7K6Ehjck=;
	b=xhDdN0U9HTF0USZEd8P1EcoNtbCcwZlOFwJAangg/yOykFiWV+al1qKbYlLWRN/6L+8u
	 AWNCyPTUb6L6BHBXGUDig0l24sWRRvVgz6BcINwX6BBgir1LeYRoyawWHNl0ZRTuBMSoq
	 zfxyr+oPEZgjd2nAMiWiC6T2foexrhMfRsOLyevIJywK7+xKffUDwfzN1XcYriTMIwfq5
	 MvdZ+Dk8DTkpb+r5wyMGaxKfBrUy8GU33nCDiz99l+rsc6ZudPQ2e8gp0mrPg94+GeDWW
	 faWNrlYYwcPqAVcfR+m6wDPXbuDAcFKJIAe6jWhbDNxuQ6NI9Tva0Qya9mRmuD/RF2Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=FTchWDqH;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A7768606A31A
	for <mptcp@lists.linux.dev>; Thu, 24 Dec 2026 11:12:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=FTchWDqH
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 1EFFE1F000DB;
	Thu, 24 Dec 2026 11:12:51 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798110772;
	bh=5ZcsODd1LCz4gCXthDiTtxJarurKanmWPnT7K6Ehjck=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc;
	b=FTchWDqHqDHPxSVR117esJAK0rsTeVUiG4C7xuw889buu1V9doLJHiUqD2bfyCvDs
	 r52fcngl/uwpQ768oJ45XYTpSv/MRXB5+tnsP+dDlqLknz264t7g2SFINcRoyw/Zfm
	 /+6ky6icF3TVaAPOyz/jTor6gscnozq2wO51XPBvaX9tkx0Es5qLRf3QaoEQwNUGXQ
	 ntTEwdRpQ6nBlyjVAoCrUtjbs06Co7J3yhai2MQ0zl+ppLGBTDzRd4mfS3+sUV5FXc
	 +Q7xyFNcYAcb2qMEjpjweNMnE9IvC2HhIchkLUy8BB0YpjJwF34OheSI1Uby6A6fp7
	 S2+kOI3b4mlOQ==
From: "Matthieu Baerts (NGI0)" <matttbe@kernel.org>
Date: Thu, 24 Dec 2026 12:12:08 +0100
Subject: [PATCH mptcp-next mptcp-net v9 15/19] selftests: mptcp: pm_nl_ctl:
 report dump errors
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
Message-Id: <20261224-mptcp-pm-userspace-id0-case-v9-15-b2d3d2611e5b@kernel.org>
References: <20261224-mptcp-pm-userspace-id0-case-v9-0-b2d3d2611e5b@kernel.org>
In-Reply-To: <20261224-mptcp-pm-userspace-id0-case-v9-0-b2d3d2611e5b@kernel.org>
To: MPTCP Linux <mptcp@lists.linux.dev>
Cc: "Matthieu Baerts (NGI0)" <matttbe@kernel.org>
X-Mailer: b4 0.17-dev
X-Developer-Signature: v=1; a=openpgp-sha256; l=2043; i=matttbe@kernel.org;
 h=from:subject:message-id; bh=lPb7fIPfEDgQloKTm2jQ1D7/b92ovSUZDMoRY4bwCE8=;
 b=owGbwMvMwCVWo/Th0Gd3rumMp9WSGLJ1/il9dL7mW/Fty6V/LTZtXVfEFxxXEXYP5Vfrnvqj3
 uHncZ7bHaUsDGJcDLJiiizSbZH5M59X8ZZ4+VnAzGFlAhnCwMUpABNZJcjIsGPai5i0WfftrjWu
 FZiX75cW0XHolMAN738dLrNKtHjZ9RkZGh2VT52x3F5S7Ow9219g1hylyrsu8eWWiVtWWka6Gsb
 yAAA=
X-Developer-Key: i=matttbe@kernel.org; a=openpgp;
 fpr=E8CB85F76877057A6E27F77AF6B7824F4269A073

When a dump fails, the error code is in the NLMSG_DONE message. It was
ignored: with an invalid token for example, pm_nl_ctl was not printing
anything, and it was exiting without an error. It was the same with
wrong arguments, e.g. a missing token: the usage was printed, but the
exit code was 0.

For the tests expecting an empty list of addresses, a failing dump then
looks like a success. Report these errors, like for the other commands.

This issue has been found by an AI code review agent (Clashiko), while
reviewing new checks expecting an empty list.

Fixes: 950c332125f6 ("selftests: mptcp: add token for dump_addr")
Signed-off-by: Matthieu Baerts (NGI0) <matttbe@kernel.org>
---
v9: new, for a pre-existing issue found by Clashiko.
---
 tools/testing/selftests/net/mptcp/pm_nl_ctl.c | 12 ++++++++++--
 1 file changed, 10 insertions(+), 2 deletions(-)

diff --git a/tools/testing/selftests/net/mptcp/pm_nl_ctl.c b/tools/testing/selftests/net/mptcp/pm_nl_ctl.c
index 36a6d39b31bb..823b17a1b56c 100644
--- a/tools/testing/selftests/net/mptcp/pm_nl_ctl.c
+++ b/tools/testing/selftests/net/mptcp/pm_nl_ctl.c
@@ -42,7 +42,7 @@ static void syntax(char *argv[])
 	fprintf(stderr, "\tlimits [<rcv addr max> <subflow max>]\n");
 	fprintf(stderr, "\tevents\n");
 	fprintf(stderr, "\tlisten <local-ip> <local-port>\n");
-	exit(0);
+	exit(1);
 }
 
 static int init_genl_req(char *data, int family, int cmd, int version)
@@ -239,8 +239,16 @@ static int do_nl_req(int fd, struct nlmsghdr *nh, int len, int max)
 	rem = ret;
 	/* Beware: the NLMSG_NEXT macro updates the 'rem' argument */
 	for (; NLMSG_OK(nh, rem); nh = NLMSG_NEXT(nh, rem)) {
-		if (nh->nlmsg_type == NLMSG_DONE)
+		if (nh->nlmsg_type == NLMSG_DONE) {
+			int dump_err = *(int *)NLMSG_DATA(nh);
+
+			if (dump_err) {
+				fprintf(stderr, "netlink dump error %d (%s)\n",
+					dump_err, strerror(-dump_err));
+				err = 1;
+			}
 			break;
+		}
 
 		if (nh->nlmsg_type == NLMSG_ERROR && nl_error(nh))
 			err = 1;

-- 
2.55.0

