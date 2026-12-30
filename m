Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798656610;
	b=V7nkgWAXgcx7RuMPDl6Al8Go3nOCC56PjgqxQ4JViUce7PwAbu1NMFaR4T30xaQ1k92X
	 Z4pj6jtfjSOkw3DUpzHXcrFCnp3X/M4/58u/TsEBRnhkg5ndufLppB8n1bYpANetCqMMm
	 AADUs9EeVyqNL51+g7Srt3yQrGrtnJKVudjRvX+0/o6giUJOgdKJYnCPOTrk/K98I6wj3
	 L9qBuXTnnJPaaCB8ML4tBBm8kpHEDZH8lHYVb7YGfz/mIOmeesGHdhX6sxDZoVvamOTEV
	 YoG98a9/9lxAosq+DFTppEipYN1bUGlHHoVyrrdYgyIV+4v5Moiyj+flrCPnyJUQIug==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798656610;
	h=Received:DKIM-Signature:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=65vLkLiJSh2zUF8ny5SbttXGkDhdZnaF2tDPes+h+P8=;
	b=A/mLJ/8wYMjygQImPxa6f6CF2g8bVZbTvIZC4knkV8x7v3eN8azGZyUhVaPkUUc+rzsp
	 18OaBq7qr4VPdyIl9AQ2PURKXdIE8+6N2Af4eLaHbIffMnP0y5KlTkI8zR2X/iqtOTn+D
	 sNbQFaJJqRxZ2FlpwwC+0mJJZOdrzf3OeT7mUFuf32eFXx50Wt8jy4mfi8e6hPHnrJygC
	 lr9KcRTWxry95fuAB+kOE2XSi5E/LhWdsovONndFu6aR3LnesQMpZSaKZAQD6E350xIma
	 NIE9AGNxmZAhDr2sfv3V2woe2MY6GKoVL6bbcI8XTw8msFZCnidn5x1n4/VKj5N8vQw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=K9sr2kWM;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 90BC0606A684
	for <mptcp@lists.linux.dev>; Wed, 30 Dec 2026 18:50:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=K9sr2kWM
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 07CF11F000DA;
	Wed, 30 Dec 2026 18:50:09 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798656610;
	bh=65vLkLiJSh2zUF8ny5SbttXGkDhdZnaF2tDPes+h+P8=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc;
	b=K9sr2kWMcU+uivvf27nGF+Tq4pl63R34liNHSuZrpH5kykftEmMAcnkba46igwyyS
	 rA1cpeQ8mSdWmMAsS4SnqsOAu7z+Nnh2iWNn7idgxjA09L5xgZH8nVnTa4Pk3J7V+D
	 cst77B+BwuH6QREv2VHhq2u6egQBXflS0uqN1FAui5RG6SEQfgb/lRQA1oKa+xOHLx
	 061HsnhAG1kq4pkL6PYgllUPNtATNSv6l7peCBs+BaX4zcLp3yi/SjU3WXvNYVCXZq
	 bz9haDP4c/VzsmaZYh6QkoxENAC3pL9xK5yjiG9CFxyOeklxGJGKmiaC+AAhr5m5x2
	 wHO6I1ILSAPVQ==
From: "Matthieu Baerts (NGI0)" <matttbe@kernel.org>
Date: Wed, 30 Dec 2026 19:49:50 +0100
Subject: [PATCH mptcp-next mptcp-net v11 17/21] selftests: mptcp:
 pm_nl_ctl: report dump errors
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
Message-Id: <20261230-mptcp-pm-userspace-id0-case-v11-17-22f201fcdea3@kernel.org>
References: <20261230-mptcp-pm-userspace-id0-case-v11-0-22f201fcdea3@kernel.org>
In-Reply-To: <20261230-mptcp-pm-userspace-id0-case-v11-0-22f201fcdea3@kernel.org>
To: MPTCP Linux <mptcp@lists.linux.dev>
Cc: "Matthieu Baerts (NGI0)" <matttbe@kernel.org>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=2936; i=matttbe@kernel.org;
 h=from:subject:message-id; bh=051QSuaFRWSr9Fh6RtkhGiVtZ/e35mBj3a3caLyR9l0=;
 b=owGbwMvMwCVWo/Th0Gd3rumMp9WSGLJNgwISTk1d19LlckP0snfFlhaDxse3g+erTHj58E+1k
 l/XfgnmjlIWBjEuBlkxRRbptsj8mc+reEu8/Cxg5rAygQxh4OIUgIncCWL4X6g0P1bmy4nXZiKT
 j5dsZNxr2Li0fpnrmY+R7fzte68L/GVkmLjpqf7KiSty2DmLzS783yOuyvd6vY3ay10dKqllNnO
 vsgEA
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
Not handled, and not new: only the first message of a reply is read,
without NLMSG_DONE when there is at least one address, and the values
are not validated by this tool, e.g. the token.
v9: new, for a pre-existing issue found by Clashiko.
v10: usage: mention the token, and use memcpy(). (Clashiko)
---
 tools/testing/selftests/net/mptcp/pm_nl_ctl.c | 17 +++++++++++++----
 1 file changed, 13 insertions(+), 4 deletions(-)

diff --git a/tools/testing/selftests/net/mptcp/pm_nl_ctl.c b/tools/testing/selftests/net/mptcp/pm_nl_ctl.c
index 36a6d39b31bb..55ca903ce144 100644
--- a/tools/testing/selftests/net/mptcp/pm_nl_ctl.c
+++ b/tools/testing/selftests/net/mptcp/pm_nl_ctl.c
@@ -35,14 +35,14 @@ static void syntax(char *argv[])
 	fprintf(stderr, "\tcsf lip <local-ip> lid <local-id> rip <remote-ip> rport <remote-port> token <token>\n");
 	fprintf(stderr, "\tdsf lip <local-ip> lport <local-port> rip <remote-ip> rport <remote-port> token <token>\n");
 	fprintf(stderr, "\tdel <id> [<ip>]\n");
-	fprintf(stderr, "\tget <id>\n");
+	fprintf(stderr, "\tget <id> [token <token>]\n");
 	fprintf(stderr, "\tset [<ip>] [id <nr>] flags [no]backup|[no]fullmesh [port <nr>] [token <token>] [rip <ip>] [rport <port>]\n");
 	fprintf(stderr, "\tflush\n");
-	fprintf(stderr, "\tdump\n");
+	fprintf(stderr, "\tdump [token <token>]\n");
 	fprintf(stderr, "\tlimits [<rcv addr max> <subflow max>]\n");
 	fprintf(stderr, "\tevents\n");
 	fprintf(stderr, "\tlisten <local-ip> <local-port>\n");
-	exit(0);
+	exit(1);
 }
 
 static int init_genl_req(char *data, int family, int cmd, int version)
@@ -239,8 +239,17 @@ static int do_nl_req(int fd, struct nlmsghdr *nh, int len, int max)
 	rem = ret;
 	/* Beware: the NLMSG_NEXT macro updates the 'rem' argument */
 	for (; NLMSG_OK(nh, rem); nh = NLMSG_NEXT(nh, rem)) {
-		if (nh->nlmsg_type == NLMSG_DONE)
+		if (nh->nlmsg_type == NLMSG_DONE) {
+			int dump_err;
+
+			memcpy(&dump_err, NLMSG_DATA(nh), sizeof(dump_err));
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

