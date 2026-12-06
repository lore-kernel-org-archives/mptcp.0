Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796536549;
	b=Yvko2JAwgT1OEVUhQZur69msRpG4RcFh9xpVOwfrG0greKqXY3GNO+7V2RloemKnurba
	 HGQBv4bjPtlciXiwQ6IwlA/lJ2nNui7f2MLXCyw6+df2wsp2vizV1xCPEzRJaMKu1eLT6
	 ue+IByDpRAtuPR1o86RwlgxrY6LJSrefJSWpoXP6PfnT/YgjU0/q0BoW3eAzn6SjLYFTk
	 j7hWNQ64184i35TaIhbFa3NGhytfo1VQzkS+2rQ5vfetbXA4DkCmoC74H3tO6NvQAZ8/O
	 4GZ0bEhQTcna9sLK0QQQXoRBESHe2MJchJ+aH7LzcmD0M6gH/rZHZqFbNNg0vMSNrhA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796536549;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Reply-To:
	 In-Reply-To:References:Subject:Message-ID:Content-Transfer-Encoding:
	 Date:MIME-Version:Content-Type;
	bh=jgn3WNlZ0AgWfLOoyFuzCqERdxCoTq3c0pGCzvwUF40=;
	b=cSkNJjiTuXiScYvH+MW0jgMEF4tXYb3rEf+5JLNKM9j/DJveyH8Jpgt+zQmA4VGoGTH9
	 jd2g3Ooc2diTwuIuhbmSvhDAxfwOcfKHGD6XyNRDK7i+srhDYIhk86eI5od1yfRS4LezD
	 WvdY+M7f1okEgEFEVElIhGfPsa6lXdIiyaxWK5zTAfOL7+cBhuFyy4odjz1FW+4EzbxWA
	 8xwkFLe9LymWDV9vsIw3VH9ZDzWNgjK1wHzC7g85YsCOi59VX9Abm+2rkx5Puo1LJ+lx3
	 NlFBXJGI95esjAm32xR/xMv0sWWwc+CKkcqdOCI2o4cdw6iB7Ublv12bivLQUWZPM1Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=VEubFMXU;
	arc=none smtp.remote-ip=209.85.210.44
Received: from mail-ot1-f44.google.com (mail-ot1-f44.google.com [209.85.210.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BF75D606A31F
	for <mptcp@lists.linux.dev>; Sun,  6 Dec 2026 05:55:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BF75D606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=VEubFMXU
Received: by mail-ot1-f44.google.com with SMTP id 46e09a7af769-862b76e3c8cso970158a34.1
        for <mptcp@lists.linux.dev>; Sat, 05 Dec 2026 21:55:48 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796536547; x=1797141347; darn=lists.linux.dev;
        h=content-type:mime-version:date:content-transfer-encoding:message-id
         :subject:references:in-reply-to:reply-to:cc:to:from:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=jgn3WNlZ0AgWfLOoyFuzCqERdxCoTq3c0pGCzvwUF40=;
        b=VEubFMXU51Ey/zZwsy3YBiwXTMhE8kNFs2bhAcxpQ33icOdM7V249yJL5aekHssRXF
         2dQM9UXJva3cNkuTfkWgH4rN6igCWvHatPGAdiDv1DnlP6HqKk8bxnOWMda+r3oXOPSN
         y1MeEYjLbPEUneWqcTROvoeM0UHaAjfRWvYdHWe9irseh7XOwpBs35r9NCw3iczKKhdf
         OkRLcCgu8Q0w9ntoZR4wRqm6MwZHlpI/4hDz9nvx7hFO7utn74A46c6JT6Tva3jQ5r8K
         XbEN6VC6ahuOSKstltmJNSrCAn+Cbms90F/bCh0qkFGqKAB6dl3/ub7TUPo/7DaKPB9l
         UCRg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796536547; x=1797141347;
        h=content-type:mime-version:date:content-transfer-encoding:message-id
         :subject:references:in-reply-to:reply-to:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=jgn3WNlZ0AgWfLOoyFuzCqERdxCoTq3c0pGCzvwUF40=;
        b=mwDabL1+FctxDpaXL3sIHecVqSjoWXQaHoen1IdG4Alx46jSGlXopFSvFS27zCnPje
         1IkYR7lY8HEue44Tof1IZfL9gTOaxgU42iG189IdvZMczw+PahSupX7oO8nfIi+tsAGz
         VrG+FpQp04ojSBYT0mQVK1Au0KIot0M6awzyJUe9/ynugjMjW7CsThnKbmk6WVGyvKex
         9EKyil5HGqQfw3chagY7b/C6G3Wj7mYlm0biXoe8U2T+TsDViISeiQH+WCzuiTTHy4wf
         fQEvnIBOhc86ow/aHMgg8/SEGkos1beVr4NSy3so5HofmCS62FkBw5lizdJ8XkvSGqc+
         BfIQ==
X-Gm-Message-State: APuU4Z8pqjVGxmL+XRLYlIovDhEXathiy3dZbk07jYiwDCMbDB5QIQmU
	yyEJR7QhuXyYV8k0lt8v24LP/Ih1W4Elz+QCwshKyt4oWYrGreLGWZUVmhxlpyk=
X-Gm-Gg: AZFdTZfmRKfMsJ7uKFUTizguf/A55K6LJ2Rpg56t13zPvEHqRG0ciND/VI/jGgOnOQu
	VtwGUsA/PhW5JyaYSQDTEOS2W8FHOO4fqcKNKGQO/4zMrgkO+yWU/AQyAifkmOQj1MGr9KEZ7Jk
	jslxevqpcHAJlqsSh7GVEARyflfWyRivrP2AsiosmpOjMKzQPYsSKp8gRi3u3fSjmYJEPPSTwjx
	zHqGfeXMQcXO3MVxP2ESyKckA9CuB3IwU8qrRCKTlozF9GaerkqF51PTbrqdBatP4SomVhkopVA
	E+RaCIs+aJkbr9WxzUrQagBpTmILv/Ig4m4zlBihEjkC3SoPXQitccwRER6kmZaeuRDCxedZa8C
	YunREJwY5j5s6H0+hd50t0OZD/nXuWp7gj+Ug9pOeWoSL7Gp38QV4LyXZJ0Evh+ZSHUS4PNOkqA
	6CeyZpo9IhinFQr5jf25spEHAsDBjqpQzpvaYy9Lej09CHR1GHThPtZ98hIfwpCvMLfeZiPTNS3
	rEt7BTsolcEzmkYG9YKglrf9LP3aVd2krgX+WTK/3Ed49QgsxWOkj7ogwNU10LC28tEFSWNCifa
	MzHCjmlhXz+Tk2Y/H5W77CtvZ9qqOKWq6yzOeh/fPA==
X-Received: by 2002:a05:6830:b16:b0:861:69b7:9a2e with SMTP id 46e09a7af769-863f899b521mr6494736a34.10.1796536547530;
        Sat, 05 Dec 2026 21:55:47 -0800 (PST)
Received: from github.com ([132.196.84.17])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-863f82f1efcsm7234630a34.13.2026.12.05.21.55.46
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 05 Dec 2026 21:55:46 -0800 (PST)
From: MPTCP CI <wpasupplicant.patchew@gmail.com>
To: Geliang Tang <tanggeliang@kylinos.cn>
Cc: mptcp@lists.linux.dev
Reply-To: mptcp@lists.linux.dev
In-Reply-To:
 <41d066cd5e7a602c2e909acd83c43672f213795e.1796531907.git.tanggeliang@kylinos.cn>
References:
 <41d066cd5e7a602c2e909acd83c43672f213795e.1796531907.git.tanggeliang@kylinos.cn>
Subject: Re: [PATCH mptcp-next v10] mptcp: count the DATA_FIN in
 mptcp_inq_hint
Message-ID: <5dba89e0-41c2-7de6-d120-43a50e851f21@gmail.com>
Content-Transfer-Encoding: quoted-printable
Date: Sun, 06 Dec 2026 05:55:45 +0000
X-Mailing-List: mptcp@lists.linux.dev
List-Id: <mptcp.lists.linux.dev>
List-Post: <mailto:mptcp@lists.linux.dev>
List-Help: <mailto:mptcp+help@lists.linux.dev>
List-Subscribe: <mailto:mptcp+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:mptcp+unsubscribe@lists.linux.dev>
List-Owner: <mailto:mptcp+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8

Hi Geliang,

Thank you for your modifications, that's great!

Our CI did some validations and here is its report:

- KVM Validation: normal (except selftest_mptcp_join): Success! =E2=9C=85
- KVM Validation: normal (only selftest_mptcp_join): Success! =E2=9C=85
- KVM Validation: debug (except selftest_mptcp_join): Unstable: 1 failed =
test(s): selftest_diag =E2=9A=A0=EF=B8=8F=20
- KVM Validation: debug (only =
selftest_mptcp_join): Success! =E2=9C=85
- KVM Validation: btf-normal (only=
 bpftest_all): Success! =E2=9C=85
- KVM Validation: btf-debug (only =
bpftest_all): Success! =E2=9C=85
- Perf: Unstable: error:sched-mem-pressure=
 regression:sched-bbr regression:sched-rmem(5) regression:sched-rr(3) =
regression:sched-serverlim(6) =E2=9A=A0=EF=B8=8F  (2 improvements, 63 new =
outliers to review)
- Task: https://github.com/multipath-tcp/mptcp_net-next=
/actions/runs/47611236578

Initiator: Patchew Applier
Commits: https://github.com/multipath-tcp/mptcp_net-next/commits/71ee931026=
de
Patchwork: https://patchwork.kernel.org/project/mptcp/list/?=
series=3D1233203


If there are some issues, you can reproduce them using =
the same environment as
the one used by the CI thanks to a docker image, e.=
g.:

    $ cd [kernel source code]
    $ docker run -v "${PWD}:${PWD}:rw" =
-w "${PWD}" --privileged --rm -it \
        --pull always =
mptcp/mptcp-upstream-virtme-docker:latest \
        auto-normal

For more details:

    https://github.com/multipath-tcp/mptcp-upstream-virt=
me-docker


Please note that despite all the efforts that have been already=
 done to have a
stable tests suite when executed on a public CI like here, =
it is possible some
reported issues are not due to your modifications. =
Still, do not hesitate to
help us improve that ;-)

Cheers,
MPTCP GH Action bot
Bot operated by Matthieu Baerts (NGI0 =
Core)
