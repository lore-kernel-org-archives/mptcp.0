Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798546078;
	b=Cw86/A8/N5ZqAfOkVLL7ycXa0O76HP+a8hYjqA/QBxWcPxMIG5jvcd8ecLqQkLm874L6
	 kpVknA7lIVm4W+48xftvGhv3Q718i5XQm2LlENqBCIto7/sl4dFIgCOg9jFmEYu6k/X21
	 szGgGFDyLyB5sINKpvG4vITi3qxBeCBXaOjHbC81mOi3fFcaW0dvBcZKJPZj1nqbkgtrE
	 Qv9joMUhXvV376tFyhVmbgLvfkvFTgPDyRfu51HJUrXC6qX0jp8uIIk8e1YpYvpoHxzvC
	 p0Wv35Fqin7F1dOHHwGgbw7hWEdnicSc+aYh9MT8ib2/Btb9CabxtCrjmW+AR2XVQuA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798546078;
	h=Received:DKIM-Signature:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=65vLkLiJSh2zUF8ny5SbttXGkDhdZnaF2tDPes+h+P8=;
	b=qXKTMvd7AGhT0f1Dn/hx0/2o5nKs+wws7zxFypA9gthcrQvCS787hmX9cv84Y1Im00tl
	 4h/ONdS/i6vH/SQKAFiFMdEkr4wBIHs/H/E4EJiU1KgtIsMcbJfYp9pMsBfSE0Z3O+rK+
	 BWGgUlNqY5SP94nI2Fn1g59AzT4wF5tKeuQaehTGnHoqSPveFwrKk0ztISFadPw4TwlcV
	 lRzfnl6I/qh0K8EFEPcmvSsASk7uffm3PcFe4YPJTqHvfY+WP9Z+xs/ltD85/87Q04PcQ
	 N1nOf7M0OwPAlzWKsnhfAcnFygC9KGaPJMHwu8LSDv9cO/idXIHEihsRJk0uwvsIeXg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=C57GkUU2;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 59891606A31F
	for <mptcp@lists.linux.dev>; Tue, 29 Dec 2026 12:07:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=C57GkUU2
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C4D101F000DA;
	Tue, 29 Dec 2026 12:07:57 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798546078;
	bh=65vLkLiJSh2zUF8ny5SbttXGkDhdZnaF2tDPes+h+P8=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc;
	b=C57GkUU2pCtTLzWOmObJXprDfRlnCFtJjKtdtYo99qm1D6PXCJgBVZLJgfylipwVR
	 qaLdGFRqglb1ZkRhvK06nMt/89d0iQnTYrwezI2N7BRswuvfVe74B+pEoXnZh5kJqK
	 lgDMILOBsRBQwsmcrBMiIIgQWLvrwnMgQW8+0aa4R+bWLJtKcv22L5MSz85j8QSaNj
	 VWKilaFYO7pSt3Y2gVaWOfezM13j/sLzEYkLyuiyIrfGiRJyAwoKgJJuNGpIeuZs7I
	 Ws5cO7E9pfut2YariI5hMzLEvMs9kpPPCzFj/SAx0nQ9u3OmQ7OxtS/9TOWB5Bnj3K
	 UVZrKn6BhvdFg==
From: "Matthieu Baerts (NGI0)" <matttbe@kernel.org>
Date: Tue, 29 Dec 2026 13:06:20 +0100
Subject: [PATCH mptcp-next mptcp-net v10 15/19] selftests: mptcp:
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
Message-Id: <20261229-mptcp-pm-userspace-id0-case-v10-15-446ff86ebfbd@kernel.org>
References: <20261229-mptcp-pm-userspace-id0-case-v10-0-446ff86ebfbd@kernel.org>
In-Reply-To: <20261229-mptcp-pm-userspace-id0-case-v10-0-446ff86ebfbd@kernel.org>
To: MPTCP Linux <mptcp@lists.linux.dev>
Cc: "Matthieu Baerts (NGI0)" <matttbe@kernel.org>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=2936; i=matttbe@kernel.org;
 h=from:subject:message-id; bh=051QSuaFRWSr9Fh6RtkhGiVtZ/e35mBj3a3caLyR9l0=;
 b=owGbwMvMwCVWo/Th0Gd3rumMp9WSGLKNF/Xe/8gVFLKM1YajM2D/niv7W0vNW1geOl4VreRY2
 hXs7HS6o5SFQYyLQVZMkUW6LTJ/5vMq3hIvPwuYOaxMIEMYuDgFYCKVtYwMzz14tvWeCttwqen+
 1OC5e1qavs7pvvG1bUON8TXz2svBm4EqGiPnWk0QjUnc9uHxoaVH1uneSJu1+bHJFG0Fp+e2r79
 xAQA=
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

