Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797274081;
	b=V7+IqKHMZF5G9WUV5vfWnWeOgrJ4pGMH3a6ajC6qwh4k2jsp90bBTmBzsZgc1h0M2E06
	 Ua+GALPNIqqYRC4Ur1mzlcq8401HFE/ruUmQ7Djnvs3Zaccvn+U5gJ4UkgnfgRr31kzp2
	 +4VL2HI7KclaOXq9LyD30xGVuYdWlpSUUUS4KaIR9rD7DQj0kVorqxeYB+diDah2+Npft
	 bhQzCUF7STB/JpR/JhQ9JND7cj4XjgxOe1/AERD8px1PYnEhLaEHxcoxB7kV9EcchO5ic
	 +6ZTVN6BsKuNtw6FR93Moc+b6hRBNWmudqa4UGqBwupKelUuQKKrnlJsCTMRdc8xxog==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797274081;
	h=Received:DKIM-Signature:From:Subject:Date:Message-Id:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:
	 Cc:X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=qtw9UUg37x/iLO1kX3OrnRVgi4+FSOIZPGDt5VpNf6Y=;
	b=oxlUMVLLd9z2Rn1I1ftGpKCc4OUXymLey/U+AJLM5SJ1yu6LNITM0iBEpdvJmeOstXjJ
	 qXuk/puNzYPCoCO9phqMI3tzqltFJnu37oLQ6buThRyXy2eDCPoMmu/qI6WymSp0MVxwX
	 mEnYqLQVsi5YcqlEFx4YyvhoIzF/0osT0a7rATA5meocAdFZVpAdwzhKkClJwyz4O934M
	 g8ZGNb2xGiPQWeRnxgOSIcsrUKUAPU2TPSDBe17WwhTiuLgiCcjNL8XBJ/CvwpLTowq5T
	 KTRijvky0oLQDKHr0nyk6LA/Vc9w6W8PLJMwF4VpNJ8vledckQkN7ZjONaRRHcwKfGQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=n8sQvYWa;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 51427606A31D;
	Mon, 14 Dec 2026 18:48:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=n8sQvYWa
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 636091F01565;
	Mon, 14 Dec 2026 18:47:57 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797274080;
	bh=qtw9UUg37x/iLO1kX3OrnRVgi4+FSOIZPGDt5VpNf6Y=;
	h=From:Subject:Date:To:Cc;
	b=n8sQvYWa5Pc+xSVaTxdy3pnMo8TEiTjuWXuRROTybSW3mG7y/WgFt5CXln1MbrSV/
	 2z30QXGMGSFQFll5sMYePbCn7SYZc5fulmRMWnswIr3ErW7/HCbyXAT+xK2r/djBDS
	 YJLavbeE8SiBOg69uxCEWqQBOg/RN837c1A25fKt5oFIqKwkIXxf8aJHyFH/wX2r3q
	 Ln1UwFGuKdqrt9tEc+VRzk2c10TYDf0UD3YwvKE+MVugoavy7rAsxK9F+2iRlTKWRu
	 7tjGW/Hgpzhp5vDrHrRA718kOD7a31hGZEL3G04T2l9i6noW3F7yFbACbex1lZMfcR
	 E9ZCMlAAyYCjg==
From: "Matthieu Baerts (NGI0)" <matttbe@kernel.org>
Subject: [PATCH net-next 00/13] mptcp: misc non-urgent fixes for v7.5
Date: Mon, 14 Dec 2026 19:47:10 +0100
Message-Id: <20261214-net-next-mptcp-misc-non-urgent-fixes-7-5-v1-0-93da7d8d2e37@kernel.org>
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
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/zWNQQrCMBBFr1Jm7YAJmopXERcx/dYROi2ZVAqld
 zcqLv7i8eD9lQxZYHRuVsp4icmoFdyuofSI2oOlq0x+74Pz7sCKUrcUHqaSJh7EEuuoPOceWvg
 uC4xbPjI652Nwp9giUM1NGV9Zaxf6V+j6Mzbfnkjl80Tb9gboYjswlgAAAA==
X-Change-ID: 20261214-net-next-mptcp-misc-non-urgent-fixes-7-5-ed12a618a7e6
To: Mat Martineau <martineau@kernel.org>, Geliang Tang <geliang@kernel.org>, 
 "David S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, 
 Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, 
 Willem de Bruijn <willemb@google.com>, Simon Horman <horms@kernel.org>, 
 Florian Westphal <fw@strlen.de>
Cc: netdev@vger.kernel.org, mptcp@lists.linux.dev, 
 "Matthieu Baerts (NGI0)" <matttbe@kernel.org>, 
 Josef Bacik <josef@toxicpanda.com>, Shuah Khan <shuah@kernel.org>, 
 linux-kselftest@vger.kernel.org, Lin Lei <llleigoing@gmail.com>, 
 Zqiang <qiang.zhang@linux.dev>, Geliang Tang <geliang@kernel.org>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=3629; i=matttbe@kernel.org;
 h=from:subject:message-id; bh=j27Y1Jxr4+fkXypy2FK/u1vllVyEJ3GF+kHD5B52kn8=;
 b=owGbwMvMwCVWo/Th0Gd3rumMp9WSGLIVLC/8T14ROX3x8ikrz2usudgRGF956fuJrgy7jOZH1
 2YYqUn5dJSyMIhxMciKKbJIt0Xmz3xexVvi5WcBM4eVCWQIAxenAEwkfQ8jw7+MJ1wivqYigu4/
 85ZMeHteQ/RMcdPlpffex2/oW9jboMPIcK1E+MZzjwkVdT8sVL88iz50b1cne0od+87VSfVzDW/
 FswEA
X-Developer-Key: i=matttbe@kernel.org; a=openpgp;
 fpr=E8CB85F76877057A6E27F77AF6B7824F4269A073

Here are some unrelated fixes, for issues mostly found by code
inspection or during reviews. They are not urgent, and can be backported
if it is easy to do so:

- Patch 1: clear the error of the previous connection on connect(), as
  TCP does, not to report it for the new one. A fix for v5.17.

- Patch 2: clear DEFER_CONNECT on disconnect, as TCP does, not to try to
  connect again at the next write(). A fix for v6.1.

- Patch 3: no longer send a reset when disconnecting in SYN_SENT: TCP
  does not send one either. A fix for a fix introduced in v6.18 and
  backported to v6.1.

- Patch 4: when sendto(MSG_FASTOPEN) fails, do not close a listener, nor
  drop the data still to be read on a closed connection. A fix for a fix
  introduced in v6.2 and backported to v6.1.

- Patch 5: do not copy the fastopening flag from a listener to a new
  socket: its disconnect could be refused. A fix for a fix introduced in
  v6.2 and backported to v6.1.

- Patch 6: when listen() is called again on a listener, do not count it
  twice, nor send a second creation event. A fix for v6.2.

- Patch 7: do not charge the memory of a subflow twice to the memory
  cgroup when it joins during accept(). A fix for v6.19.

- Patches 8-9: do not count the endpoint of the initial subflow as used
  each time it is re-added with the signal and subflow flags: new
  endpoints were no longer used after a while. A fix, with a test, for a
  fix introduced in v6.11 and backported to v6.1.

- Patch 10: add missing memory barriers when a DATA_FIN is received, not
  to delay its processing on weakly-ordered architectures. A fix for
  v5.9.

- Patch 11: do not count the data read with MSG_PEEK in the receive
  buffer autotuning: reading the same data several times was growing
  this buffer, up to its limit. Found when investigating another issue
  with this autotuning. A fix for a fix introduced in v6.12 and
  backported to v6.1.

- Patch 12: do not count the DATA_FIN in SIOCINQ: TCP does not count the
  FIN either. A fix for v5.17.

- Patch 13: with TCP_CM_INQ, only count the end of the stream after a
  DATA_FIN or a FIN, as TCP does, e.g. no longer after a reset.

Signed-off-by: Matthieu Baerts (NGI0) <matttbe@kernel.org>
---
Geliang Tang (3):
      mptcp: add missing memory barriers for rcv_data_fin_seq
      mptcp: add mptcp_inq() for SIOCINQ
      mptcp: use SOCK_DONE in mptcp_inq_hint

Josef Bacik (1):
      mptcp: pm: kernel: don't count signal+subflow ID 0 endp

Lin Lei (1):
      mptcp: exclude MSG_PEEK from receive buffer autotuning

Matthieu Baerts (NGI0) (8):
      mptcp: clear sk_err on connect(), as TCP does
      mptcp: clear DEFER_CONNECT on disconnect
      mptcp: no fastclose reset from SYN_SENT subflows
      mptcp: fastopen: keep listeners and connections
      mptcp: don't inherit fastopening from a listener
      mptcp: count a listener once when listen() is called again
      mptcp: don't charge a subflow twice when it joins during accept()
      selftests: mptcp: join: check re-adding signal+subflow ID 0 endp

 net/mptcp/options.c                             |  1 +
 net/mptcp/pm_kernel.c                           |  6 ++-
 net/mptcp/protocol.c                            | 53 ++++++++++++++++++++-----
 tools/testing/selftests/net/mptcp/mptcp_join.sh | 13 +++++-
 4 files changed, 60 insertions(+), 13 deletions(-)
---
base-commit: 5522001ea087422dccd05018e1b7ec9dc1060cd7
change-id: 20261214-net-next-mptcp-misc-non-urgent-fixes-7-5-ed12a618a7e6

Best regards,
--  
Matthieu Baerts (NGI0) <matttbe@kernel.org>

